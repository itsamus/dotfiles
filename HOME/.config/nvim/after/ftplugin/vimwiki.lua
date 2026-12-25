-- ───────────────────────────╮
-- after/ftplugin/vimwiki.lua │
-- ───────────────────────────┴─────────────────────────────────────────────────
-- Table of Contents

-- 1.Local-Options
vim.opt_local.shiftwidth = 2
vim.opt_local.tabstop = 2
vim.opt_local.softtabstop = 2
vim.opt_local.expandtab = true
vim.opt_local.conceallevel = 2
vim.opt_local.number = false


-- ─────────────────────────────────────────────────────────────────────────────
-- 2.Highlight-Hidden-Chars

vim.api.nvim_set_hl(0, "Conceal", { fg = "#fd9d62" })

-- Delete old matched
for _, m in ipairs(vim.fn.getmatches()) do
  if m.group == "Conceal" then
    vim.fn.matchdelete(m.id)
  end
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.Bullet-Configuration

local cycle = {
  { offset = 0, char = "●" },
  { offset = 2, char = "○" },
  { offset = 4, char = "◆" },
  { offset = 6, char = "◇" },
}


-- Bullets stay predictable
local prio = 10
for block = 0, 4 do
  local base = block * 8
  for _, item in ipairs(cycle) do
    local total_spaces = base + item.offset
    local indent = total_spaces > 0 and ([[\s\{]] .. total_spaces .. [[\}]]) or ""
    -- Match the "+", "-", "*" bullets, filter the "- [ ]" checkboxes
    local pattern = "^" .. indent .. [[\zs[-+*]\ze\s\+\%(\[\)\@!]]
    vim.fn.matchadd("Conceal", pattern, prio, -1, { conceal = item.char })
    prio = prio + 1
  end
end


-- Allow Enter (r) and o/O (o) to carry over in comment/list lines via formatoptions
vim.opt_local.formatoptions:append({ "r", "o" })


-- Splits a line into indentation, header level, and title (Markdown or Vimwiki style)
local function parse_header(line, syntax)
  local indent, rest = line:match("^(%s*)(.*)$")
  indent = indent or ""
  rest = rest or ""

  if syntax == "markdown" then
    local hashes, title = rest:match("^(#+)%s+(.-)%s*$")
    if hashes then
      return #hashes, indent, title
    end
    return 0, indent, rest
  end

  local leading, title, trailing = rest:match("^(=+)%s*(.-)%s*(=*)%s*$")
  if leading and #trailing > 0 then
    return #leading, indent, title
  end
  return 0, indent, rest
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 4.Cycle-Header-Level

local function format_header(level, indent, title, syntax)
  if level <= 0 then
    return indent .. title
  end
  if syntax == "markdown" then
    return indent .. string.rep("#", level) .. " " .. title
  end
  local marker = string.rep("=", level)
  return indent .. marker .. " " .. title .. " " .. marker
end


local function cycle_vimwiki_header()
  local line = vim.api.nvim_get_current_line()
  local syntax = vim.b.vimwiki_syntax or "default"
  local level, indent, title = parse_header(line, syntax)
  local next_level = (level >= 6) and 0 or (level + 1)

  vim.api.nvim_set_current_line(format_header(next_level, indent, title, syntax))
end

vim.keymap.set("n", "=", cycle_vimwiki_header, {
  buffer = true,
  desc = "Cycle Vimwiki header level 0-6-0",
})


-- ─────────────────────────────────────────────────────────────────────────────
-- 5.Cycle-Order-For-Checkboxes

local states = { " ", ".", "o", "x", "X" }


local function next_state(state)
  for i, s in ipairs(states) do
    if s == state then
      return states[(i % #states) + 1]
    end
  end
  return states[1]
end


local function parse_checkbox(line)
  local indent, bullet, state, rest = line:match("^(%s*)([-*+])%s+%[(.)%](.*)$")
  if not indent then
    return nil
  end
  return {
    indent = #indent,
    indent_str = indent,
    bullet = bullet,
    state = state,
    rest = rest,
  }
end

local function format_checkbox(item, state)
  return string.format("%s%s [%s]%s", item.indent_str, item.bullet, state, item.rest)
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 6.Determine-Parent-Status-Based-On-Child-Checkboxes

local function rollup_state(child_states)
  local all_done = true
  local all_empty = true

  for _, s in ipairs(child_states) do
    if s ~= "X" then
      all_done = false
    end
    if s ~= " " then
      all_empty = false
    end
  end

  if all_done then
    return "X"
  end
  if all_empty then
    return " "
  end
  return "."
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 7.Toggle-Checkbox-And-Synchronize-Childs-With-Parents

local function cycle_vimwiki_checkbox_tree()
  local bufnr = 0
  local cursor_row = vim.api.nvim_win_get_cursor(0)[1] -- 1-based lineindex
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  local current = parse_checkbox(lines[cursor_row] or "")
  if not current then
    return
  end

  local target_state = next_state(current.state)
  lines[cursor_row] = format_checkbox(current, target_state)


  --Propagate-Down-To-Nested-Childs
  for r = cursor_row + 1, #lines do
    local child = parse_checkbox(lines[r])
    if not child or child.indent <= current.indent then
      break
    end
    lines[r] = format_checkbox(child, target_state)
  end


  -- Propagate-Up-To-Nested-Partents
  local scan_row = cursor_row - 1
  local child_indent_limit = current.indent

  while scan_row >= 1 do
    local parent = parse_checkbox(lines[scan_row])
    if not parent then
      break
    end

    if parent.indent < child_indent_limit then
      local direct_states = {}
      local direct_indent = nil

      for r = scan_row + 1, #lines do
        local item = parse_checkbox(lines[r])
        if not item or item.indent <= parent.indent then
          break
        end
        if direct_indent == nil then
          direct_indent = item.indent
        end
        if item.indent == direct_indent then
          table.insert(direct_states, item.state)
        end
      end

      if #direct_states > 0 then
        lines[scan_row] = format_checkbox(parent, rollup_state(direct_states))
      end

      child_indent_limit = parent.indent
    end

    scan_row = scan_row - 1
  end

  vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, lines)
end

vim.keymap.set("n", "<C-Space>", cycle_vimwiki_checkbox_tree, {
  buffer = true,
  desc = "Cycle Vimwiki checkbox with parent/child sync",
})


-- ─────────────────────────────────────────────────────────────────────────────
-- 8.Create-Checkbox-Glyphs

local cb_ns = vim.api.nvim_create_namespace("vimwiki_checkbox_glyphs")
local cb_glyphs = {
  [" "] = { char = "󰄱", hl = "VimwikiCheckboxEmpty",   text_hl = "VimwikiCheckboxTextEmpty" },
  ["."] = { char = "", hl = "VimwikiCheckboxPartial", text_hl = "VimwikiCheckboxTextPartial" },
  ["o"] = { char = "󱔀", hl = "VimwikiCheckboxActive",  text_hl = "VimwikiCheckboxTextActive" },
  ["x"] = { char = "", hl = "VimwikiCheckboxEnd",     text_hl = "VimwikiCheckboxTextEnd" },
  ["X"] = { char = "", hl = "VimwikiCheckboxDone",    text_hl = "VimwikiCheckboxTextDone" },
}


-- Draws extmarks for checkbox icons and optional text coloring in the buffer
local function render_checkbox_glyphs(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].filetype ~= "vimwiki" then
    return
  end

  vim.api.nvim_buf_clear_namespace(bufnr, cb_ns, 0, -1)
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

  for i, line in ipairs(lines) do
    local indent, bullet, state = line:match("^(%s*)([-*+])%s+%[(.)%]")
    local info = state and cb_glyphs[state]
    if indent and bullet and info then
      local start_col = #indent
      local close_bracket = line:find("]", start_col + #bullet + 1, true)
      if close_bracket then
        -- icon sits above the base-conceal layer
        pcall(vim.api.nvim_buf_set_extmark, bufnr, cb_ns, i - 1, start_col, {
          end_col = close_bracket,
          conceal = info.char,
          hl_group = info.hl,
          priority = 150,
        })

        local text_start = line:find("%S", close_bracket + 1)
        if text_start and info.text_hl then
          -- text color after the checkbox
          pcall(vim.api.nvim_buf_set_extmark, bufnr, cb_ns, i - 1, text_start - 1, {
            end_col = #line,
            hl_group = info.text_hl,
            priority = 120,
          })
        end
      end
    end
  end
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 9.Automatisation-Of-Checkboxes

local cb_group = vim.api.nvim_create_augroup("vimwiki_checkbox_conceal", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "TextChanged", "TextChangedI" }, {
  group = cb_group,
  buffer = 0,
  callback = function(ev)
    -- Reset, because plugins or window switches may alter `conceallevel`/`concealcursor`
    vim.opt_local.conceallevel = 2
    vim.opt_local.concealcursor = ""
    render_checkbox_glyphs(ev.buf)
  end,
})

vim.opt_local.conceallevel = 2
vim.opt_local.concealcursor = ""
render_checkbox_glyphs(0)


-- ─────────────────────────────────────────────────────────────────────────────
-- 10.Checkbox-Keymap

vim.keymap.set("i", "<CR>", function()
  local line = vim.api.nvim_get_current_line()
  local prefix = vim.fn.pumvisible() == 1 and "<C-e>" or "" -- First, close any completion menu that may be open.

  -- Empty bullet or empty checkbox (e.g., "    - " or "    - [ ] ") with no text following it
  if line:match("^%s*[-+*]%s+%[[ xX.-]%]%s*$") or line:match("^%s*[-+*]%s*$") then
    local leading_spaces = #(line:match("^ *") or "")
    if leading_spaces >= 2 then
      return prefix .. "<C-]><Esc>0xxA"
    elseif leading_spaces == 1 then
      return prefix .. "<C-]><Esc>0xA"
    end
    return prefix .. "<C-]><Esc>:VimwikiReturn 1 5<CR>"
  end

  local is_bullet = line:match("^%s*[-+*]%s+") ~= nil
  local keys = prefix .. "<C-]><Esc>:VimwikiReturn 1 5<CR>"

  if is_bullet then
    return keys .. "<C-o>0  <End>"
  end

  return keys
end, { buffer = true, expr = true, silent = true })


-- ─────────────────────────────────────────────────────────────────────────────
-- 11.Diary-Daily-File-Format

-- local function open_diary_yyyymmdd()
--   local path = vim.fn["vimwiki#vars#get_wikilocal"]("path")
--   local diary_rel = vim.fn["vimwiki#vars#get_wikilocal"]("diary_rel_path")
--   local ext = vim.fn["vimwiki#vars#get_wikilocal"]("ext")
--
--   if path == "" or diary_rel == "" or ext == "" then
--     vim.notify("Vimwiki diary-pad is nog niet beschikbaar in deze buffer", vim.log.levels.WARN)
--     return
--   end
--
--   local dir = vim.fs.joinpath(path, diary_rel)
--   local target = vim.fs.joinpath(dir, os.date("%Y%m%d") .. ext)
--
--   vim.fn.mkdir(dir, "p")
--   vim.cmd("edit " .. vim.fn.fnameescape(target))
-- end
