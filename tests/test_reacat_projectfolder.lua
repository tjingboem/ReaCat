-- lua5.4 tests/test_reacat_projectfolder.lua   (from the ReaCat repo root)
-- The project's own ReaCat folder (23 Dec 2026): only the used shapes (red border) are copied there, an unused one goes,
-- an unsaved project writes nothing, and another computer brings the shapes back into its catalogue (not the deleted ones).
package.path = "lib/?.lua;" .. package.path
local root = os.tmpname() os.remove(root) root = root .. "_reacat_projfolder"
os.execute("mkdir -p '" .. root .. "/res' '" .. root .. "/res2' '" .. root .. "/proj'")
local proj, ext, projFile = {}, {}, ""
local res = root .. "/res"
reaper = {
  GetResourcePath = function() return res end,
  RecursiveCreateDirectory = function(p) os.execute("mkdir -p '" .. p .. "'") return 1 end,
  EnumerateFiles = function(dir, i) if i < 0 then return nil end local p = io.popen("find '" .. dir .. "' -maxdepth 1 -type f 2>/dev/null | sort") local k = 0
    for path in p:lines() do if k == i then p:close() return (path:match("([^/]+)$")) end k = k + 1 end p:close() return nil end,
  GetExtState = function(s, k) return ext[s .. "/" .. k] or "" end, SetExtState = function(s, k, v) ext[s .. "/" .. k] = v end,
  GetProjExtState = function(_, s, k) local v = proj[s .. "/" .. k] return v and 1 or 0, v or "" end,
  SetProjExtState = function(_, s, k, v) proj[s .. "/" .. k] = (v ~= "") and v or nil return 1 end,
  MarkProjectDirty = function() end, genGuid = function() return "{G}" end, GetProjectName = function() return "T.RPP" end,
  GetProjectPath = function() return root .. "/proj/" end,
  EnumProjects = function() return "PROJ", projFile end,
}
local Cat = dofile("lib/ReaCat.lua")
local fails, total = 0, 0
local function check(name, ok, extra) total = total + 1 if not ok then fails = fails + 1 end print((ok and "ok   " or "FAIL ") .. name .. (extra and ("  " .. tostring(extra)) or "")) end
local function exists(p) local f = io.open(p, "rb") if f then f:close() return true end return false end
local function files(dir) local t = {} local p = io.popen("ls '" .. dir .. "' 2>/dev/null") for l in p:lines() do t[#t + 1] = l end p:close() return t end
local function read(p) local f = io.open(p, "rb") local s = f:read("a") f:close() return s end

local a = assert(Cat.send{ kind = "curve", source = "t", name = "a", points = { { t = 0, v = 0.1 }, { t = 1, v = 0.9 } } })
local b = assert(Cat.send{ kind = "curve", source = "t", name = "b", points = { { t = 0, v = 0.5 }, { t = 1, v = 0.2 } } })
local ha, hb = Cat.get(a).hash, Cat.get(b).hash
local pdir = root .. "/proj/ReaCat"

-- unsaved: nothing is written
Cat.useAdd{ hash = ha, what = "item", guid = "{I1}", tool = "T", label = "" }
check("unsaved project: no folder", Cat.projectCatDir() == nil and not exists(pdir))

-- saved: the used one only, byte for byte as in the catalogue
projFile = root .. "/proj/T.RPP"
local w, r = Cat.keepInProject()
check("saved: one shape written", w == 1 and r == 0, w .. "/" .. r)
check("the used shape is in the folder, the unused one not", exists(pdir .. "/" .. a .. ".reacat") and not exists(pdir .. "/" .. b .. ".reacat"))
check("the copy is the catalogue's file", read(pdir .. "/" .. a .. ".reacat") == Cat.export(a))
w, r = Cat.keepInProject()
check("again: nothing written", w == 0 and r == 0)

-- a new use is copied at once (useAdd)
Cat.useAdd{ hash = hb, what = "param", guid = "p", tool = "T", label = "" }
check("useAdd copies the newly used shape", exists(pdir .. "/" .. b .. ".reacat"))

-- a note changed in the catalogue: the copy follows
Cat.update(a, { note = "changed" })
w = Cat.keepInProject()
check("an edited entry is written again", w == 1 and read(pdir .. "/" .. a .. ".reacat") == Cat.export(a))

-- no longer used: the file goes (usePrune with the item gone)
Cat.usePrune(function(rec) return rec.guid ~= "{I1}" end)
check("a shape no longer used leaves the folder", not exists(pdir .. "/" .. a .. ".reacat") and exists(pdir .. "/" .. b .. ".reacat"))
local other = io.open(pdir .. "/notes.txt", "wb") other:write("mine") other:close()
Cat.keepInProject()
check("a file that is not a ReaCat entry is left alone", exists(pdir .. "/notes.txt"))
os.remove(pdir .. "/notes.txt")

-- another computer: an empty catalogue gets the shape back, with its id
res = root .. "/res2"
check("the other catalogue is empty", #Cat.list() == 0)
local n = Cat.bringFromProject()
check("one shape comes in", n == 1 and Cat.get(b) ~= nil, n)
check("it is the same shape (hash)", Cat.get(b) and Cat.get(b).hash == hb)
check("a second time: nothing new", Cat.bringFromProject() == 0)
w, r = Cat.keepInProject()
check("the folder stays as it is", w == 0 and r == 0 and #files(pdir) == 1, w .. "/" .. r)

-- a used shape the catalogue lacks stays in the folder (it was not brought back yet)
res = root .. "/res3"
w, r = Cat.keepInProject()
check("a used shape missing from the catalogue is not removed", r == 0 and exists(pdir .. "/" .. b .. ".reacat"))

-- deleted on purpose: it stays deleted
res = root .. "/res2"
Cat.delete(b)
check("deleted from the catalogue", Cat.get(b) == nil)
check("bringing back skips a deleted entry", Cat.bringFromProject() == 0 and Cat.get(b) == nil)

os.execute("rm -rf '" .. root .. "'")
print(string.format("%d of %d passed", total - fails, total))
os.exit(fails == 0 and 0 or 1)
