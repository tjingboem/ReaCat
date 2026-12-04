-- Offline test of lib/ReaCatLink.lua with a stand-in `reaper`. Run from the repo root:  lua5.4 tests/test_reacat_link.lua
package.path = "lib/?.lua;" .. package.path
local root = (os.getenv("TMPDIR") or "/tmp") .. "/reacat_link_" .. os.time() .. "_" .. math.random(100000)
local dir = root .. "/ReaCat"
os.execute("mkdir -p '" .. dir .. "'")
local ext = {}
reaper = {
  EnumerateFiles = function(d, i)
    if i < 0 then return nil end
    local p = io.popen("find '" .. d .. "' -maxdepth 1 -type f 2>/dev/null | sort")
    local k = 0
    for path in p:lines() do
      if k == i then p:close() return (path:match("([^/]+)$")) end
      k = k + 1
    end
    p:close()
    return nil
  end,
  GetExtState = function(s, k) return ext[s .. "/" .. k] or "" end,
  SetExtState = function(s, k, v) ext[s .. "/" .. k] = v end,
}
local Link = require("ReaCatLink")
local fails, checks = 0, 0
local function check(c, msg) checks = checks + 1 if not c then fails = fails + 1 print("FAIL: " .. msg) end end
local function put(name, text) local f = io.open(dir .. "/" .. name, "wb") f:write(text) f:close() end

-- the selection file
check(Link.writeSelected(dir, "20261204_100000_001"), "writeSelected: written")
local f = io.open(dir .. "/_selected.txt", "rb"); local txt = f:read("a"); f:close()
check(txt == "20261204_100000_001\n", "writeSelected: one line, the id")
check(not Link.writeSelected(dir, ""), "writeSelected: an empty id is not written")
check(not Link.writeSelected(root .. "/nowhere", "x"), "writeSelected: a missing folder is reported")

-- the signature and the watcher
put("a.reacat", "x")
local w = Link.watcher(function() return dir end, ".reacat")
check(w.tick(10) == false, "watcher: the first look only remembers")
check(ext["ReaCat/stamp"] == nil, "watcher: no stamp yet")
check(w.tick(10.5) == false, "watcher: looks at most once a second")
put("b.reacat", "y")
check(w.tick(12) == true and ext["ReaCat/stamp"] == "1", "watcher: a new file moves the stamp")
check(w.tick(14) == false, "watcher: nothing new, nothing moves")
put("notes.txt", "z")
check(w.tick(16) == false, "watcher: other files are not entries")
put("_ping.txt", "2026-12-04 10:00:00\n1")
check(w.tick(18) == true and ext["ReaCat/stamp"] == "2", "watcher: a new ping (the same curve sent again) moves the stamp")
put("_ping.txt", "2026-12-04 10:00:00\n2")
check(w.tick(20) == true and ext["ReaCat/stamp"] == "3", "watcher: the ping changes again")
os.remove(dir .. "/a.reacat")
check(w.tick(22) == true and ext["ReaCat/stamp"] == "4", "watcher: a removed file moves the stamp")
os.execute("rm -rf '" .. root .. "'")
print(checks .. " checks, " .. fails .. " failed")
os.exit(fails == 0 and 0 or 1)
