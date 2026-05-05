-- table_style.lua
-- Pandoc Lua filter: applies Word table style to all tables during docx conversion.
-- The style name must match a table style defined in the reference-doc template.
--
-- Usage: pandoc ... --lua-filter=scripts/table_style.lua
--
-- Reads TABLE_STYLE env var (default: "GridTable4-Accent1").

local DEFAULT_STYLE = "GridTable4-Accent1"

local function get_style()
  local env = os.getenv("TABLE_STYLE")
  return env and env ~= "" and env or DEFAULT_STYLE
end

-- Pandoc 2.11+ Table AST: (Attr, Caption, ColSpec*, TableHead, TableBody*, TableFoot)
-- Setting custom-style on the table Attr makes the docx writer apply that Word table style.
function Table(el)
  local style = get_style()
  -- Merge into existing attributes, preserving id and classes
  local attrs = el.attr or pandoc.Attr()
  attrs.attributes["custom-style"] = style
  el.attr = attrs
  return el
end
