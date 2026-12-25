local M = {}

--- Achterhaalt en transformeert de commentstring van de huidige buffer.
--- @return string De aangepaste commentstring
function M.addComment()
  local cs = vim.bo.commentstring

  -- Fallback als de commentstring leeg is
  if not cs or cs == "" then
    cs = "// %s"
  end

  -- Splits de commentstring op basis van de placeholder '%s'
  local left, right = cs:match("(.*)%%s(.*)")

  if not left then
    return cs
  end

  left = vim.trim(left)
  right = right and vim.trim(right) or ""

  -- Controleer of er zowel een prefix als een suffix bestaat (bijv. /* %s */)
  if right ~= "" then
    return string.format("%s %%s %s", left, right)
  else
    -- Als de prefix uit 1 teken/symbool bestaat, verdubbel deze dan
    if vim.fn.strchars(left) == 1 then
      left = left .. left
    end
    return string.format("%s %%s", left)
  end
end

local function escape_lua_pattern(str)
  return (str:gsub("[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%1"))
end

local function get_comment_bounds()
  local fmt = M.addComment()
  local left, right = fmt:match("(.*)%%s(.*)")
  left = vim.trim(left or "//")
  right = vim.trim(right or "")
  return escape_lua_pattern(left), escape_lua_pattern(right)
end

local function matches_comment_line(line, inner_pattern)
  local left_pat, right_pat = get_comment_bounds()
  if right_pat ~= "" then
    return line:match("^%s*" .. left_pat .. "%s*" .. inner_pattern .. "%s*" .. right_pat .. "%s*$") ~= nil
  end
  return line:match("^%s*" .. left_pat .. "%s*" .. inner_pattern .. "%s*$") ~= nil
end

local function is_toc_title(line)
  return matches_comment_line(line, "Table of Contents")
end

local function is_toc_heading(line)
  return matches_comment_line(line, "%d+%.%S+.*")
end

local function is_divider(line)
  return matches_comment_line(line, "─+/?/?/?")
end

function M.foldexpr(lnum)
  local line = vim.fn.getline(lnum)

  -- Zoek waar de Table of Contents begint
  local toc_start = 0
  for i = 1, vim.fn.line("$") do
    if is_toc_title(vim.fn.getline(i)) then
      toc_start = i
      break
    end
  end

  -- Alles tot en met de lege regel na "Table of Contents" blijft open
  if toc_start == 0 or lnum <= toc_start + 1 then
    return 0
  end

  -- Nieuwe sectie start een fold op niveau 1
  if is_toc_heading(line) then
    return ">1"
  end

  -- Alles vóór de eerste sectiekop niet vouwen
  local has_prev_heading = false
  for i = lnum - 1, toc_start + 1, -1 do
    if is_toc_heading(vim.fn.getline(i)) then
      has_prev_heading = true
      break
    end
  end
  if not has_prev_heading then
    return 0
  end

  -- Scheidingslijnen direct boven de volgende sectiekop horen bij de vorige sectie
  if is_divider(line) then
    local next_lnum = vim.fn.nextnonblank(lnum + 1)
    if next_lnum > 0 and is_toc_heading(vim.fn.getline(next_lnum)) then
      return 1
    end
  end

  return 1
end

function M.foldtext()
  return vim.fn.getline(vim.v.foldstart)
end

function M.setup()
  vim.opt_local.foldmethod = "expr"
  vim.opt_local.foldexpr = "v:lua.require'core.fold'.foldexpr(v:lnum)"
  vim.opt_local.foldtext = "v:lua.require'core.fold'.foldtext()"
  vim.opt_local.fillchars:append({ fold = " " })
end

return M
