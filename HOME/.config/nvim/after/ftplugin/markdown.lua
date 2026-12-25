-- ────────────────────────────╮
-- after/ftplugin/markdown.lua │
-- ────────────────────────────┴────────────────────────────────────────────────
-- Table of Contents

-- 1.Local Settings

vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2

vim.opt_local.number = false
vim.opt_local.relativenumber = false

vim.opt_local.spell = true
-- vim.opt_local.spellcapcheck = true
-- vim.opt_local.spellfile = true
vim.opt_local.spelllang = "en"


-- ─────────────────────────────────────────────────────────────────────────────
-- 2.Format-Options-&-Indentation-Helpers

-- Prevent Neovim's default comment/list formatoptions from causing double indentation on <CR> and o
vim.opt_local.formatoptions:remove({ "r", "o" })

-- Extract leading whitespace from the current line and normalize tabs to spaces
-- using shiftwidth so continuation lines align accurately.
local function get_line_indent(line)
  local leading = line:match("^(%s*)") or ""
  -- Convert tabs to spaces based on shiftwidth for exact alignment
  local sw = vim.bo.shiftwidth > 0 and vim.bo.shiftwidth or 2
  return leading:gsub("\t", string.rep(" ", sw))
end


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.Auto-Continue-Checkboxes

-- Build the key sequence used to insert a new checkbox line after <CR> or o,
-- or clear an empty checkbox so the user can exit the list.
local function checkbox_next_line(mode_prefix)
  local line = vim.api.nvim_get_current_line()

  -- Match e.g. "  - [ ] text" or "- [x] text"
  local bullet, content = line:match("^%s*([%-%*+])%s+%[([ xX])%]%s*(.*)$")
  if not bullet then
    return mode_prefix
  end

  -- Empty checkbox -> clear the current line so you can exit the list
  if content == "" then
    return "<Esc>\"_cc"
  end

  local indent = get_line_indent(line)
  local next_checkbox = indent .. bullet .. " [ ] "

  if mode_prefix == "o" then
    -- Create a clean blank line without auto-indent first, then insert the exact prefix
    return "o<Esc>\"_cc" .. next_checkbox .. "<Esc>A"
  end

  -- For <CR> in insert mode: move to a new line, clear any auto-indent, and insert next_checkbox
  return "<CR><Esc>\"_cc" .. next_checkbox .. "<Esc>A"
end

-- Insert a new unchecked checkbox when pressing Enter in Insert mode
vim.keymap.set("i", "<CR>", function()
  return checkbox_next_line("<CR>")
end, { buffer = true, expr = true, desc = "Markdown: new checkbox on Enter" })

-- Insert a new unchecked checkbox when pressing o in Normal mode
vim.keymap.set("n", "o", function()
  return checkbox_next_line("o")
end, { buffer = true, expr = true, desc = "Markdown: new checkbox on o" })


-- ─────────────────────────────────────────────────────────────────────────────
-- 4.Toggle-Checkboxes

-- Cycle the current line between checked/unchecked checkbox, bulleted checkbox, or plain checkbox.
local function toggle_checkbox()
  local row = vim.api.nvim_win_get_cursor(0)[1]
  local line = vim.api.nvim_get_current_line()

  -- If a checkbox already exists on the line: toggle between [ ] and [x]
  local updated, count = line:gsub("^(%s*[%-%*+]%s+%[)([ xX])(%])", function(prefix, state, suffix)
    return prefix .. (state == " " and "x" or " ") .. suffix
  end, 1)

  if count > 0 then
    vim.api.nvim_buf_set_lines(0, row - 1, row, false, { updated })
    return
  end

  --  If a plain bullet exists (- text): convert it into "- [x] text"
  local bullet_updated, bullet_count = line:gsub("^(%s*[%-%*+]%s+)(.*)$", "%1[x] %2", 1)
  if bullet_count > 0 then
    vim.api.nvim_buf_set_lines(0, row - 1, row, false, { bullet_updated })
    return
  end

  -- If it is a plain text line: prepend "- [x] " while preserving indentation
  local indent, text = line:match("^(%s*)(.*)$")
  vim.api.nvim_buf_set_lines(0, row - 1, row, false, { indent .. "- [x] " .. text })
end

-- Works in both Normal mode and Insert mode
vim.keymap.set({ "n", "i" }, "<C-Space>", toggle_checkbox, {
  buffer = true,
  desc = "Markdown: toggle checkbox",
})



-- ─────────────────────────────────────────────────────────────────────────────
-- 5.Markdown-Callouts-Picker

-- Load the custom Telescope picker and path to the Markdown callout templates
local callouts_picker = require("plugins.telescope.markdown_callouts_telescope")
local callouts_path = vim.fn.stdpath("config") .. "/lua/fileLayout/markdown_callouts.txt"

-- Open the callouts picker in Normal mode for the current buffer
vim.keymap.set("n", "<leader>ft", function()
  callouts_picker.insert_from_file({ filepath = callouts_path })
end, { buffer = true, desc = "Telescope: insert Markdown callout" })


-- ─────────────────────────────────────────────────────────────────────────────
