-- ReaCatLink.lua: what the ReaCat WINDOW does so that a plug-in can work with the catalogue (4 Dec 2026, for ReaSpace).
-- A plug-in cannot call REAPER or this script, but the catalogue is a folder of plain files, so the plug-in reads and writes them itself. Two things
-- need the window's help:
--   1. which curve is SELECTED in the window: written to <catalogue>/_selected.txt (the id, one line) when the selection changes;
--   2. files that appear from outside (a plug-in sent a curve): the window sees that the folder has changed and moves the `stamp` counter of ExtState
--      section ReaCat up, so every open picker lists again. A plug-in that sends writes `_ping.txt` too (a counter), so that "the same curve sent again"
--      (which only changes a file, not the names) is noticed as well.
-- Pure Lua; only reaper.EnumerateFiles, GetExtState, SetExtState and io. Not a copy shared with the other tools: only the ReaCat window uses it.
-- Tests: tests/test_reacat_link.lua.

local M = {}

local SECTION = "ReaCat"

function M.writeSelected(dir, id)
  if not id or id == "" then return false end
  local f = io.open(dir .. "/_selected.txt", "wb")
  if not f then return false end
  f:write(id, "\n")
  f:close()
  return true
end

-- A short word that changes when the files of the folder change: how many entries, a sum of their names, and what `_ping.txt` says.
function M.signature(dir, ext)
  local n, sum, i = 0, 0, 0
  if reaper.EnumerateFiles then
    reaper.EnumerateFiles(dir, -1)          -- REAPER caches a listing; -1 makes it look again
    while true do
      local f = reaper.EnumerateFiles(dir, i)
      if not f then break end
      if f:sub(-#ext) == ext then
        n = n + 1
        for j = 1, #f do sum = (sum * 31 + f:byte(j)) % 4294967291 end
      end
      i = i + 1
    end
  end
  local ping = ""
  local pf = io.open(dir .. "/_ping.txt", "rb")
  if pf then ping = (pf:read("a") or ""):gsub("%s+", " ") pf:close() end
  return n .. ":" .. sum .. ":" .. ping
end

-- A watcher: call w.tick(now) from the frame loop (it looks at the folder once a second at most). When the folder changed since the last look it
-- moves the stamp up by one and returns true. The first look only remembers.
function M.watcher(getDir, ext)
  local w = { last = nil, looked = -1e9 }
  function w.tick(now)
    if now - w.looked < 1.0 then return false end
    w.looked = now
    local sig = M.signature(getDir(), ext)
    local changed = (w.last ~= nil and sig ~= w.last)
    w.last = sig
    if changed then
      reaper.SetExtState(SECTION, "stamp", tostring((tonumber(reaper.GetExtState(SECTION, "stamp")) or 0) + 1), false)
    end
    return changed
  end
  return w
end

return M
