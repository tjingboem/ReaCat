-- lua5.4 tests/test_reacat_filekind.lua   (from the ReaCat repo root)
-- The usage kind "file" (a WAV that ReaIR made from a curve): it counts only while the file exists in the project's folder.
package.path = "lib/?.lua;" .. package.path
local root = os.tmpname() os.remove(root) root = root .. "_reacat_file"
os.execute("mkdir -p '" .. root .. "/res' '" .. root .. "/proj'")
local proj, ext = {}, {}
reaper = {
  GetResourcePath = function() return root .. "/res" end,
  RecursiveCreateDirectory = function(p) os.execute("mkdir -p '" .. p .. "'") return 1 end,
  EnumerateFiles = function(dir, i) if i < 0 then return nil end local p = io.popen("find '" .. dir .. "' -maxdepth 1 -type f 2>/dev/null | sort") local k = 0
    for path in p:lines() do if k == i then p:close() return (path:match("([^/]+)$")) end k = k + 1 end p:close() return nil end,
  GetExtState = function(s, k) return ext[s .. "/" .. k] or "" end, SetExtState = function(s, k, v) ext[s .. "/" .. k] = v end,
  GetProjExtState = function(_, s, k) local v = proj[s .. "/" .. k] return v and 1 or 0, v or "" end,
  SetProjExtState = function(_, s, k, v) proj[s .. "/" .. k] = v return 1 end,
  MarkProjectDirty = function() end, genGuid = function() return "{G}" end, GetProjectName = function() return "T.RPP" end,
  GetProjectPath = function() return root .. "/proj/" end,
}
local Cat = dofile("lib/ReaCat.lua")
local fails, total = 0, 0
local function check(name, ok, extra) total = total + 1 if not ok then fails = fails + 1 end print((ok and "ok   " or "FAIL ") .. name .. (extra and ("  " .. tostring(extra)) or "")) end
local pts = { { t = 0, v = 0.2 }, { t = 1, v = 0.9 } }
local id = assert(Cat.send{ kind = "curve", source = "t", name = "c", points = pts })
local h = Cat.get(id).hash
local function wav(name) local f = io.open(root .. "/proj/" .. name, "wb") f:write("x") f:close() end
wav("a.wav") wav("b.wav")
Cat.useAdd{ hash = h, what = "file", guid = "a.wav", tool = "ReaIR", label = "IR a.wav" }
Cat.useAdd{ hash = h, what = "file", guid = "b.wav", tool = "ReaIR", label = "IR b.wav" }
check("two files: the curve is used twice", Cat.usedHashes()[h] == 2 and #Cat.usedBy(h) == 2)
check("placeExists is true for a file in the project's folder", Cat.placeExists(Cat.usedBy(h)[1]))
os.remove(root .. "/proj/a.wav")
check("one file deleted: used once, the record of the deleted file is not listed", Cat.usedHashes()[h] == 1 and #Cat.usedBy(h) == 1 and Cat.usedBy(h)[1].guid == "b.wav")
os.remove(root .. "/proj/b.wav")
check("both deleted: not used any more (no red border)", Cat.usedHashes()[h] == nil and #Cat.usedBy(h) == 0)
wav("b.wav")
check("a file that comes back counts again", Cat.usedHashes()[h] == 1)
Cat.useAdd{ hash = h, what = "param", guid = "x", tool = "T", label = "" }
os.remove(root .. "/proj/b.wav")
check("other kinds are not affected (a parameter place always counts)", Cat.usedHashes()[h] == 1)
-- the Impulses folder of the project (ReaIR since 1 Dec 2026): a file there counts too, and goes when deleted
os.execute("mkdir -p '" .. root .. "/proj/Impulses'")
local fi = io.open(root .. "/proj/Impulses/c.wav", "wb") fi:write("x") fi:close()
Cat.useAdd{ hash = h, what = "file", guid = "c.wav", tool = "ReaIR", label = "IR c.wav" }
check("a file in the Impulses folder counts", Cat.usedHashes()[h] == 2, Cat.usedHashes()[h])
os.remove(root .. "/proj/Impulses/c.wav")
check("deleted from the Impulses folder: it does not count any more", Cat.usedHashes()[h] == 1)
os.execute("rm -rf '" .. root .. "'")
print(string.format("\n%d checks, %d failed", total, fails))
os.exit(fails == 0 and 0 or 1)
