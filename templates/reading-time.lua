-- Reading time of dated pages (the notes), at 238 words per minute (average silent reading), shown next to the date.
function Pandoc(doc)
  if not doc.meta.date then return nil end
  local words = 0
  doc.blocks:walk { Str = function(s) if s.text:match("%w") then words = words + 1 end end }
  doc.meta["reading-time"] = tostring(math.max(1, math.floor(words / 238 + 0.5)))
  return doc
end
