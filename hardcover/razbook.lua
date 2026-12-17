-- razbook.lua: font and node list functions for razbook.cls (LuaLaTeX).
razbook = razbook or {}

local glyph_id = node.id('glyph')
local glue_id = node.id('glue')
local penalty_id = node.id('penalty')
local hyphen = 0x2D

-- The old-style figure one of EB Garamond has the shape of a small capital I.
-- The font also has a one with a flag, but no font feature selects it.
fonts.handlers.otf.addfeature{
  name = 'razone', type = 'substitution',
  data = { ['one.osf'] = 'one.01', ['one.tosf'] = 'one.tosf01' },
}

local function is_letter(n)
  return n ~= nil and n.id == glyph_id and tex.getlccode(n.char) ~= 0
end

-- A letter, or a mark that opens a quotation or a parenthesis.
local opener = { [0x60] = true, [0x2018] = true, [0x201C] = true,
  [0x28] = true, [0x5B] = true }
local function starts_text(n)
  return is_letter(n) or (n ~= nil and n.id == glyph_id and opener[n.char] == true)
end

-- LuaTeX gives no hyphenation points to a word that touches "--" or "---",
-- and the text has 3,600 such dashes. Zero glue on each side of the dash lets
-- the two words hyphenate. The penalties keep the dash off the start of a
-- line and let a line end after it, but not before a closing quotation mark.
local function dashes(head, tail)
  local n = head
  while n do
    local nxt = n.next
    if n.id == glyph_id and n.char == hyphen then
      local first, last = n, n
      while last ~= tail and last.next and last.next.id == glyph_id
          and last.next.char == hyphen do
        last = last.next
      end
      nxt = last.next
      if first ~= last then
        if is_letter(first.prev) then
          local p = node.new(penalty_id)
          p.penalty = 10000
          node.insert_before(head, first, p)
          node.insert_before(head, first, node.new(glue_id))
        end
        if last ~= tail and starts_text(last.next) then
          local p = node.new(penalty_id)
          p.penalty = tex.exhyphenpenalty
          node.insert_after(head, last, p)
          node.insert_after(head, p, node.new(glue_id))
        end
      end
      if last == tail then break end
    end
    if n == tail then break end
    n = nxt
  end
  lang.hyphenate(head, tail)
end
luatexbase.add_to_callback('hyphenate', dashes, 'razbook.dashes')

-- A font in which "i" and "m" have the same width is a monospace font.
local mono = {}
local function is_mono(id)
  local m = mono[id]
  if m == nil then
    local f = font.getfont(id)
    local c = f and f.characters
    m = c ~= nil and c[0x69] ~= nil and c[0x6D] ~= nil
      and c[0x69].width == c[0x6D].width
    mono[id] = m
  end
  return m
end

-- Print 1 when nine of ten glyphs of the current paragraph are monospace.
-- The class sets such a paragraph ragged right, because the spaces of a
-- monospace font do not stretch enough to justify a line of long identifiers.
function razbook.monopar()
  local all, tt = 0, 0
  for g in node.traverse_id(glyph_id, tex.nest[tex.nest.ptr].head) do
    all = all + 1
    if is_mono(g.font) then tt = tt + 1 end
  end
  tex.sprint((all > 0 and tt * 10 >= all * 9) and '1' or '0')
end
