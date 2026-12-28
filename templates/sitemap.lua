-- After the build: list the same addresses in the sitemap, without "index.html".
local name = "_site/sitemap.xml"
local f = io.open(name)
if f then
  local s = f:read("a"):gsub("/index%.html</loc>", "/</loc>")
  f:close()
  f = assert(io.open(name, "w"))
  f:write(s)
  f:close()
end
