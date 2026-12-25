-- ────────────────────────╮
-- autocommands for neovim │
-- ────────────────────────┴────────────────────────────────────────────────────
-- Table of Contents

-- 1. Restore last cursor position when reopening a file
-- 2. Highlight the yanked text for 500ms

-- ─────────────────────────────────────────────────────────────────────────────
-- 1. Restore last cursor position when reopening a file

Config.new_autocmd("BufReadPost", "*", function()
  local mark = vim.api.nvim_buf_get_mark(0, '"')
  local lcount = vim.api.nvim_buf_line_count(0)
  if mark[1] > 0 and mark[1] <= lcount then
    pcall(vim.api.nvim_win_set_cursor, 0, mark)
  end
end, "Herstel cursorpositie bij openen")

-- ─────────────────────────────────────────────────────────────────────────────
-- 2. Highlight the yanked text for 500ms

Config.new_autocmd("TextYankPost", "*", function()
  vim.hl.on_yank({
    higroup = "IncSearch",
    timeout = 500,
  })
end, "Highlight tekst bij het yanken")

Config.new_autocmd("TextPutPost", "*", function()
  vim.hl.on_yank({
    higroup = "IncSearch",
    timeout = 500,
  })
end, "Highlight tekst bij het yanken")

-- no auto continue comments on new line
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("no_auto_comment", {}),
  callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- auto resize splits when the terminal's window is resized
vim.api.nvim_create_autocmd("VimResized", {
  command = "wincmd =",
})
-- ─────────────────────────────────────────────────────────────────────────────

-- When you open a file and don’t have write permissions,
-- you can call :w!! and it will auto sudo the file for you.
-- Saves me practically every time I edit a system file. Sandwich reference
vim.cmd('ca w!! w !sudo tee >/dev/null "%"')

-- My colorscheme
vim.cmd("colorscheme itsamus")

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "*"} , -- pas aan naar jouw bestandstypen
  callback = function()
    require("core.fold").setup()
  end,
})

local trim_group = vim.api.nvim_create_augroup("TrimTrailingWhitespace", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
  group = trim_group,
  pattern = "*",
  callback = function()
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})


-- vim.api.nvim_create_autocmd("FileType", {
  --   pattern = "vimwiki",
  --   callback = function()
    --     vim.opt_local.conceallevel = 2
    --
    --     vim.api.nvim_set_hl(0, "Conceal", { fg = "#fd9d62" })
    --
    --     -- Verwijder eventuele oude matches op dit window zodat herladen geen dubbele matches geeft
    --     for _, m in ipairs(vim.fn.getmatches()) do
    --       if m.group == "Conceal" then
    --         vim.fn.matchdelete(m.id)
    --       end
    --     end
    --
    --     local cycle = {
      --       { offset = 0, char = "●" },
      --       { offset = 2, char = "○" },
      --       { offset = 4, char = "◆" },
      --       { offset = 6, char = "◇" },
      --     }
      --
      --     local prio = 10
      --     -- Herhaalt elke 8 spaties (0..7, 8..15, 16..23, ...)
      --     for block = 0, 4 do
      --       local base = block * 8
      --       for _, item in ipairs(cycle) do
      --         local total_spaces = base + item.offset
      --         local indent = total_spaces > 0 and ([[\s\{]] .. total_spaces .. [[\}]]) or ""
      --         -- Sluit checkboxes uit (zoals '- [ ]' of '- [x]')
      --         local pattern = "^" .. indent .. [[\zs[-+*]\ze\s\+\%(\[\)\@!]]
      --         vim.fn.matchadd("Conceal", pattern, prio, -1, { conceal = item.char })
      --         prio = prio + 1
      --       end
      --     end
      --   end,
      -- })
