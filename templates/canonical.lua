-- Official address of each page for search engines, without "index.html".
function Meta(meta)
  local root, input = quarto.project.directory, quarto.doc.input_file
  if not (root and input) then return nil end
  local path = pandoc.path.make_relative(input, root):gsub("\\", "/"):gsub("%.qmd$", ".html"):gsub("index%.html$", "")
  quarto.doc.include_text("in-header", '<link rel="canonical" href="https://brcharron.github.io/' .. path .. '">')
end
