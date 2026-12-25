-- ───────────────────────────────╮
-- lua/plugins/vimwiki/colors.lua │
-- ───────────────────────────────┴─────────────────────────────────────────────
-- Table of Contents
-- 1.Colors-And-Namespaces

local hl = vim.api.nvim_set_hl
local ns = vim.api.nvim_create_namespace("vimwiki_header_equals")
local header_ns = vim.api.nvim_create_namespace("vimwiki_file_header")
local toc_ns = vim.api.nvim_create_namespace("vimwiki_toc_text")
local body_ns = vim.api.nvim_create_namespace("vimwiki_body_text")

-- Headers
local header_colors = {
  "#f92649", -- 1: Rood
  "#ff8942", -- 2: Oranje
  "#ffe66d", -- 3: Geel
  "#a6e22e", -- 4: Groen
  "#89bdff", -- 5: Cyaan / Lichtblauw
  "#8b7c5b", -- 6: Paars
}


-- ─────────────────────────────────────────────────────────────────────────────
-- 2.Helper-Functions

local function darken_hex(hex, factor)
  local clean = hex:gsub("#", "")
  local r = tonumber(clean:sub(1, 2), 16)
  local g = tonumber(clean:sub(3, 4), 16)
  local b = tonumber(clean:sub(5, 6), 16)

  r = math.max(0, math.min(255, math.floor(r * factor + 0.5)))
  g = math.max(0, math.min(255, math.floor(g * factor + 0.5)))
  b = math.max(0, math.min(255, math.floor(b * factor + 0.5)))

  return string.format("#%02x%02x%02x", r, g, b)
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.Basic-Highlights

-- Checkboxes
local checkbox_colors = {
  VimwikiCheckboxEmpty   = "#f92649",
  VimwikiCheckboxPartial = "#fc9354",
  VimwikiCheckboxActive  = "#FFFF87",
  VimwikiCheckboxEnd     = "#00FFAF",
  VimwikiCheckboxDone    = "#00d700",
}

-- Text
local checkbox_text_map = {
  VimwikiCheckboxEmpty   = "VimwikiCheckboxTextEmpty",
  VimwikiCheckboxPartial = "VimwikiCheckboxTextPartial",
  VimwikiCheckboxActive  = "VimwikiCheckboxTextActive",
  VimwikiCheckboxEnd     = "VimwikiCheckboxTextEnd",
  VimwikiCheckboxDone    = "VimwikiCheckboxTextDone",
}

-- Headers
local function apply_base_highlights()
  for level, fg in ipairs(header_colors) do
    hl(0, "VimwikiHeader" .. level, { fg = fg, bold = true })
  end

  hl(0, "VimwikiHeaderChar", {})
  hl(0, "VimwikiFileHeader", { fg = "#585858" })
  hl(0, "VimwikiFileHeaderLink", { fg = "#4493f8" })
  hl(0, "VimwikiFileHeaderDoubleColon", { fg = "#f9e2af" })
  hl(0, "VimwikiFileHeaderMeta", { fg = "#8b7c5b" })
  hl(0, "VimwikiTOCEntry", { fg = "#f9e2af" })
  hl(0, "VimwikiBodyText", { fg = "#fbf4ea" })

  -- Statuswords
  hl(0, "VimwikiTodoWord",    { fg = "#ff5555", bold = true, italic = false })
  hl(0, "VimwikiDoneWord",    { fg = "#50fa7b", bold = true, italic = false })
  hl(0, "VimwikiPendingWord", { fg = "#ffb86c", bold = true, italic = false })
  hl(0, "VimwikiHoldWord",    { fg = "#bd93f9", bold = true, italic = false })

  for group, fg in pairs(checkbox_colors) do
    hl(0, group, { fg = fg, bold = true })
    -- Provide a dimmed text color, making the icon/symbol stand out more.
    hl(0, checkbox_text_map[group], { fg = darken_hex(fg, 0.7) })
  end
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 4.Extmarks-For-Headers-TOC-And-Body

local function find_header_bounds(lines)
  local sep = string.rep("-", 80)
  local first_sep, second_sep = nil, nil

  for i, line in ipairs(lines) do
    if line == sep then
      if not first_sep then
        first_sep = i
      elseif not second_sep then
        second_sep = i
        break
      end
    end
  end

  return first_sep, second_sep
end

local function color_file_header(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].filetype ~= "vimwiki" then
    return
  end

  vim.api.nvim_buf_clear_namespace(bufnr, header_ns, 0, -1)

  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  local first_sep, second_sep = find_header_bounds(lines)
  if not (first_sep and second_sep) then
    return
  end

  for i = first_sep, second_sep do
    local line = lines[i]
    vim.api.nvim_buf_set_extmark(bufnr, header_ns, i - 1, 0, {
      end_col = #line,
      hl_group = "VimwikiFileHeader",
      priority = 250,
    })

    if line:match("^%s*tite%s*:") or line:match("^%s*title%s*:") or line:match("^%s*created%s*:") then
      local after_key = line:match("^%s*[%a]+%s*:%s*(.-)%s*$")
      if after_key and #after_key > 0 then
        local start_col = line:find(after_key, 1, true)
        if start_col then
          vim.api.nvim_buf_set_extmark(bufnr, header_ns, i - 1, start_col - 1, {
            end_col = start_col - 1 + #after_key,
            hl_group = "VimwikiFileHeaderMeta",
            priority = 300,
          })
        end
      end
    end

    local pos = 1
    while true do
      local s, e = line:find("%[%[.-%]%]", pos)
      if not s then
        break
      end

      vim.api.nvim_buf_set_extmark(bufnr, header_ns, i - 1, s - 1, {
        end_col = e,
        hl_group = "VimwikiFileHeaderLink",
        priority = 300,
      })

      pos = e + 1
    end

    if line:match("^%s*tags%s*:") then
      local after_key = line:match("^%s*tags%s*:%s*(.*)$")
      if after_key then
        local base_offset = #line - #after_key
        pos = 1
        while true do
          local s, e = after_key:find(":[^:%s]+:", pos)
          if not s then
            break
          end

          local inner_start = base_offset + s + 1
          local inner_end = base_offset + e - 1
          vim.api.nvim_buf_set_extmark(bufnr, header_ns, i - 1, inner_start - 1, {
            end_col = inner_end,
            hl_group = "VimwikiFileHeaderDoubleColon",
            priority = 300,
          })

          pos = e
        end
      end
    end
  end
end

local function color_toc_entries(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].filetype ~= "vimwiki" then
    return
  end

  vim.api.nvim_buf_clear_namespace(bufnr, toc_ns, 0, -1)

  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  for i, line in ipairs(lines) do
    local s, e = line:find("%[%[#.-%]%]")
    if s and line:match("^%s*[%*%-]%s+%[%[#.-%]%]%s*$") then
      vim.api.nvim_buf_set_extmark(bufnr, toc_ns, i - 1, s - 1, {
        end_col = e,
        hl_group = "VimwikiTOCEntry",
        priority = 300,
      })
    end
  end
end

local function color_body_text(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].filetype ~= "vimwiki" then
    return
  end

  vim.api.nvim_buf_clear_namespace(bufnr, body_ns, 0, -1)

  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  local first_sep, second_sep = find_header_bounds(lines)
  local in_toc = false

  for i, line in ipairs(lines) do
    local in_header = first_sep and second_sep and i >= first_sep and i <= second_sep
    if line:match("^=+%s*Table of Contents%s*=+$") then
      in_toc = true
    elseif in_toc and line:match("^=+%s+.+%s*=+$") then
      in_toc = false
    end

    local is_heading = line:match("^%s*(=+).+%1%s*$") ~= nil
    local is_toc_item = line:match("^%s*[%*%-]%s+%[%[#.-%]%]%s*$") ~= nil
    local is_checkbox = line:match("^%s*[%*%-]%s+%[[%s%.oOXx]%]") ~= nil
    local has_color_span = line:match("<span[^>]*style=[\"'][^\"']*color:") ~= nil

    if not in_header and not in_toc and not is_heading and not is_toc_item and not is_checkbox and not has_color_span and #line > 0 then
      vim.api.nvim_buf_set_extmark(bufnr, body_ns, i - 1, 0, {
        end_col = #line,
        hl_group = "VimwikiBodyText",
        priority = 100,
      })
    end
  end
end

local function color_header_equals(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].filetype ~= "vimwiki" then
    return
  end

  -- First, clear old extmarks to prevent duplicate markers when redrawing.
  vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)

  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  for i, line in ipairs(lines) do
    local row = i - 1 -- Extmarks use 0-based line numbers
    local leading = line:match("^%s*(=+)")
    if leading then
      local level = math.min(#leading, 6)
      local start_col = line:find("=", 1, true) - 1
      local group = "VimwikiHeader" .. level

      -- Highlight the '=' signs at the beginning of the line
      vim.api.nvim_buf_set_extmark(bufnr, ns, row, start_col, {
        end_col = start_col + #leading,
        hl_group = group,
        priority = 200,
      })

      -- Trim trailing whitespace so trailing '=' characters still match (byte-based for extmarks)
      local trimmed = line:gsub("%s+$", "")
      local trailing = trimmed:match("(=+)$")
      if trailing then
        local len = #trailing
        local end_col = #trimmed
        local t_start = end_col - len
        vim.api.nvim_buf_set_extmark(bufnr, ns, row, t_start, {
          end_col = end_col,
          hl_group = group,
          priority = 200,
        })
      end
    end
  end
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 5.Autocmds

-- Apply immediately when loading the module
apply_base_highlights()

-- clear = true prevents duplicate autocmds when this module is reloaded
local group = vim.api.nvim_create_augroup("vimwiki_custom_colors", { clear = true })

-- Restore highlights and header extmarks after a theme change
vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = function()
    apply_base_highlights()
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      color_file_header(bufnr)
      color_toc_entries(bufnr)
      color_body_text(bufnr)
      color_header_equals(bufnr)
    end
  end,
})

-- Activate syntax matches and live header coloring as soon as a vimwiki buffer opens
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "vimwiki",
  callback = function(args)
    apply_base_highlights()
    -- Set word matches per buffer/filetype for TODO/DONE/PENDING/HOLD
    vim.cmd([[
    syntax match VimwikiTodoWord    "\<TODO\>"
    syntax match VimwikiDoneWord    "\<DONE\>"
    syntax match VimwikiPendingWord "\<PENDING\>"
    syntax match VimwikiHoldWord    "\<HOLD\>"
    ]])

    color_file_header(args.buf)
    color_toc_entries(args.buf)
    color_body_text(args.buf)
    color_header_equals(args.buf)

    -- Buffer-local autocmds so that changes to headers are immediately visible
    vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
      group = group,
      buffer = args.buf,
      callback = function(ev)
        color_file_header(ev.buf)
        color_toc_entries(ev.buf)
        color_body_text(ev.buf)
        color_header_equals(ev.buf)
      end,
    })
  end,
})

return { name = "colors" }


-- ─────────────────────────────────────────────────────────────────────────────
