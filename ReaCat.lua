-- ReaCat — the catalogue of envelopes. Load this into the Actions list once (ReaScript: Load...) and run it.
-- Every tool that makes a curve can "Send to ReaCat and the world"; every tool that needs a curve can take one from here.
-- Spec: doc/ReaCat_Spec.md. The files are in <REAPER resource folder>/Data/ReaCat/.
-- ReaSnap (optional): the window title carries the instance number and Close All closes it (pieces 2 and 5 of the Integration Contract).

local missing = {}
if not reaper.ImGui_CreateContext then missing[#missing + 1] = "ReaImGui (install it with ReaPack)" end
if #missing > 0 then
  reaper.MB("ReaCat needs: " .. table.concat(missing, ", "), "ReaCat", 0)
  return
end

local here = ({ reaper.get_action_context() })[2]:match("^(.*)[/\\][^/\\]*$") or "."
package.path = here .. "/lib/?.lua;" .. package.path
local Cat = require("ReaCat")
local Picker = require("ReaCatPicker")
local Link = require("ReaCatLink")   -- for plug-ins (ReaSpace): the selected curve in a file, and files that appear from outside

-- ReaSnap Integration Contract pieces 2 and 5. Without the file (or without ReaSnap) the window is simply "ReaCat".
local ReaSnap = (function()
  local ok, mod = pcall(require, "ReaSnap_Integration")
  if ok and type(mod) == "table" then return mod end
  return { windowTitle = function(name) return name end, shouldClose = function() return false end }
end)()

-- One window at a time (ReaCat is one view of one catalogue; two windows would only confuse): when another ReaCat window is open, this start
-- asks that one to come to the front and ends. The open window renews a time stamp from its own frame loop (nothing runs in the background);
-- a stamp older than two seconds counts as gone, so a window that crashed never blocks a new one. (REAPER's "Terminate or New instance?" question
-- has to be answered "New instance" for a second start to get this far, as with the other tools.)
local SEC = "ReaCat_Window"
do
  local stamp = tonumber(reaper.GetExtState(SEC, "stamp"))
  if stamp and reaper.GetExtState(SEC, "open") == "1" and reaper.time_precise() - stamp < 2.0 then
    reaper.SetExtState(SEC, "focus", "1", false)
    return
  end
end
local function stampWindow()
  reaper.SetExtState(SEC, "stamp", string.format("%.3f", reaper.time_precise()), false)
  reaper.SetExtState(SEC, "open", "1", false)
end
local function unstampWindow()
  reaper.DeleteExtState(SEC, "stamp", false)
  reaper.DeleteExtState(SEC, "open", false)
end
stampWindow()
reaper.atexit(unstampWindow)

local ctx = reaper.ImGui_CreateContext("ReaCat")
local st = Picker.new()
local watcher = Link.watcher(Cat.dir, Cat.EXT)   -- a curve that a plug-in wrote into the folder: the stamp moves, the pickers list again
local publishedId = nil
local lastStamp = reaper.time_precise()
-- 26 Nov 2026: the shapes above the information panel got 70 px more height (the panel is 20 px lower, the window 50 px higher). A window that was opened before
-- keeps the size it was saved with, so ONCE (ExtState ReaCat/layout, kept between sessions) the window is made 50 px higher than it was.
local layoutStage = (reaper.GetExtState(SEC, "layout") == "70px") and 2 or 0      -- 0: read the size, 1: make it higher, 2: done
local layoutW, layoutH = 980, 760

-- The project's ReaCat folder (lib: keepInProject / bringFromProject). When the window starts and when another project (or the same one under a
-- new name) becomes the current one: shapes in the folder that the catalogue lacks come in, then the folder is brought up to date. When the
-- project is saved (changed -> saved): the folder is brought up to date. Twice a second.
local projWatch = { t = 0, key = nil, dirty = nil }
local function watchProject(now)
  if now - projWatch.t < 0.5 then return end
  projWatch.t = now
  local r = { pcall(reaper.EnumProjects, -1) }
  if not r[1] or not r[2] then return end
  local key = tostring(r[2]) .. "|" .. tostring(r[3] or "")
  local d = reaper.IsProjectDirty(r[2])
  if key ~= projWatch.key then
    projWatch.key = key
    local ok, n = pcall(Cat.bringFromProject)
    if ok and n > 0 then
      st.msg, st.msgAt = n .. (n == 1 and " shape" or " shapes") .. " came in from the project's ReaCat folder", now
      st.dirty = true                                     -- the list is read again
    end
    pcall(Cat.keepInProject)
  elseif projWatch.dirty == 1 and d == 0 then
    pcall(Cat.keepInProject)
  end
  projWatch.dirty = d
end

local function loop()
  local now = reaper.time_precise()
  if now - lastStamp > 0.5 then stampWindow() lastStamp = now end
  watchProject(now)
  watcher.tick(now)
  if reaper.GetExtState(SEC, "focus") == "1" then
    reaper.DeleteExtState(SEC, "focus", false)
    reaper.ImGui_SetNextWindowFocus(ctx)                  -- another start asked for this window to come to the front
  end
  reaper.ImGui_SetNextWindowSize(ctx, 980, 760, reaper.ImGui_Cond_FirstUseEver())
  if layoutStage == 1 then
    reaper.ImGui_SetNextWindowSize(ctx, layoutW, layoutH + 50, reaper.ImGui_Cond_Always())
    layoutStage = 2
    reaper.SetExtState(SEC, "layout", "70px", true)
  end
  reaper.ImGui_SetNextWindowSizeConstraints(ctx, 560, 420, 2400, 1600)
  local visible, open = reaper.ImGui_Begin(ctx, ReaSnap.windowTitle("ReaCat"), true)
  -- ReaSnap's Close All: checked outside the visible gate, so it also works while the window is collapsed.
  if ReaSnap.shouldClose() then open = false end
  if visible then
    if layoutStage == 0 then layoutW, layoutH = reaper.ImGui_GetWindowSize(ctx) layoutStage = 1 end
    Picker.draw(ctx, st, { browser = true, kind = "curve" })   -- shapes only: no rules in ReaCat (26 Nov 2026)
    if st.focus and st.focus ~= publishedId then               -- the curve looked at is the selected one: ReaSpace's "From ReaCat" takes it (4 Dec 2026)
      if Link.writeSelected(Cat.dir(), st.focus) then publishedId = st.focus end
    end
    reaper.ImGui_End(ctx)
  end
  if open then
    reaper.defer(loop)
  else
    unstampWindow()
    if reaper.ImGui_DestroyContext then reaper.ImGui_DestroyContext(ctx) end
  end
end

reaper.defer(loop)
