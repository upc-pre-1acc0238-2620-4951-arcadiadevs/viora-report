-- Gives every unnumbered heading its own PDF destination.
-- Pandoc writes "\section*{...}\addcontentsline{...}" for headings marked {-},
-- and \addcontentsline then reuses the previous anchor, so the table of
-- contents and the PDF bookmarks open the wrong page. This filter writes the
-- entry itself, right after a \phantomsection placed below the heading.

local levels = { "section", "subsection", "subsubsection", "paragraph", "subparagraph" }

function Header(el)
  if not FORMAT:match("latex") then return nil end
  if not el.classes:includes("unnumbered") or el.classes:includes("unlisted") then
    return nil
  end
  local level = levels[el.level]
  if not level then return nil end
  el.classes:insert("unlisted")
  local title = pandoc.write(pandoc.Pandoc({ pandoc.Plain(el.content) }), "latex")
  title = title:gsub("%s+$", "")
  -- The anchor goes inside the heading, so it lands on the page where the
  -- title is printed; the entry right after it then points to that anchor.
  el.content:insert(1, pandoc.RawInline("latex", "\\phantomsection{}"))
  local entry = pandoc.RawBlock("latex",
    "\\addcontentsline{toc}{" .. level .. "}{" .. title .. "}")
  return { el, entry }
end
