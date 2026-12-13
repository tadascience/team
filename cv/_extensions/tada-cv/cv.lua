-- A CV is plain Markdown. This filter gives its three conventions a look:
--
--   ### Role {org="Company" dates="2018 - 2023"}   a position
--   ⬢                                              drawn in the accent colour
--   the metadata of the document                   the header of the page
local typst = quarto.doc.is_format("typst")
local html = quarto.doc.is_format("html")

local function raw(text) return pandoc.RawInline("typst", text) end

-- Inlines, as the content of a Typst function call.
local function call(name, inlines)
  local out = pandoc.Inlines({ raw("#" .. name .. "[") })
  out:extend(inlines)
  out:insert(raw("]"))
  return out
end

local function span(class, inlines)
  if typst then return call(class, inlines) end
  return pandoc.Inlines({ pandoc.Span(inlines, pandoc.Attr("", { class })) })
end

-- "tada⬢science" is the wordmark; elsewhere the hexagon is a separator.
local function hexagons(text)
  local out = pandoc.Inlines({})
  local rest = text
  while true do
    local from, to = rest:find("⬢", 1, true)
    if not from then break end
    if from > 1 then out:insert(pandoc.Str(rest:sub(1, from - 1))) end
    if typst then
      out:insert(raw("#cv-hex;"))
    else
      out:insert(pandoc.Span("⬢", pandoc.Attr("", { "cv-hex" })))
    end
    rest = rest:sub(to + 1)
  end
  if rest ~= "" then out:insert(pandoc.Str(rest)) end
  return out
end

local function organisation(name)
  if name == "tada⬢science" then
    local out = span("cv-tada", pandoc.Inlines({ pandoc.Str("tada") }))
    out:extend(hexagons("⬢science"))
    return out
  end
  return pandoc.Inlines(name)
end

local function position(el)
  local org, dates = el.attributes.org, el.attributes.dates
  if not (org or dates) then return nil end
  local content = pandoc.Inlines(el.content)
  if org then
    content:insert(pandoc.Str(" — "))
    if org == "tada⬢science" then
      content:extend(span("cv-muted", organisation(org)))
    else
      content:extend(organisation(org))
    end
  end
  if dates then
    content:extend(span("cv-muted", pandoc.Inlines(" — " .. dates)))
  end
  el.content = content
  el.attributes.org, el.attributes.dates = nil, nil
  return el
end

local function str(el)
  if el.text:find("⬢", 1, true) then return hexagons(el.text) end
end

local function header(doc)
  local meta = doc.meta
  local blocks = pandoc.Blocks({})
  local function line(class, inlines)
    blocks:insert(pandoc.Div({ pandoc.Plain(inlines) }, pandoc.Attr("", { class })))
  end
  line("cv-headline", pandoc.Inlines(meta.headline))
  if meta.phone then line("cv-phone", pandoc.Inlines(meta.phone)) end
  local email = pandoc.utils.stringify(meta.email)
  line("cv-link", { pandoc.Link(email, "mailto:" .. email) })
  for _, link in ipairs(meta.links or {}) do
    local url = pandoc.utils.stringify(link)
    line("cv-link", { pandoc.Link(url, url) })
  end
  return blocks
end

function Pandoc(doc)
  doc.blocks = doc.blocks:walk({ Header = position })
  local top = header(doc):walk({ Str = str })
  doc.blocks = doc.blocks:walk({ Str = str })
  local name = pandoc.utils.stringify(doc.meta.title)
  local photo = pandoc.utils.stringify(doc.meta.photo)
  -- What comes before the first section is the summary, next to the photo.
  local summary, rest = pandoc.Blocks({}), pandoc.Blocks({})
  for _, block in ipairs(doc.blocks) do
    if block.t == "Header" or #rest > 0 then rest:insert(block) else summary:insert(block) end
  end
  local out = pandoc.Blocks({})
  if typst then
    out:insert(pandoc.RawBlock("typst", '#cv-header("' .. name .. '", "' .. photo .. '")['))
    for _, div in ipairs(top) do
      local content = div.content[1].content
      out:insert(pandoc.Plain(call(div.classes[1], content)))
    end
    out:insert(pandoc.RawBlock("typst", "#v(0.8em)"))
    out:extend(summary)
    out:insert(pandoc.RawBlock("typst", "]"))
  elseif html then
    local text = pandoc.Blocks({ pandoc.Header(1, name) })
    text:extend(top)
    text:insert(pandoc.Div({ pandoc.Plain({ pandoc.Link("PDF", "index.pdf") }) }, pandoc.Attr("", { "cv-link" })))
    text:extend(summary)
    local alt = "Portrait of " .. name
    out:insert(pandoc.Div({
      pandoc.Div(text, pandoc.Attr("", { "cv-identity" })),
      pandoc.Div({
        pandoc.Plain({ pandoc.Image(alt, photo, "", pandoc.Attr("", { "cv-photo" })) }),
      }, pandoc.Attr("", { "cv-comb" })),
    }, pandoc.Attr("", { "cv-header" })))
  end
  out:extend(rest)
  doc.blocks = out
  return doc
end
