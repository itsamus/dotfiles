local M = {}

-- Collects all diary files matching YYYY-MM-DD.<ext> in the current buffer's directory
-- and returns the sorted list along with the 1-based index of the current file.
local function get_diary_files(bufnr)
  local path = vim.api.nvim_buf_get_name(bufnr)
  if path == "" then
    -- Unnamed buffer cannot be part of a diary directory.
    return nil, nil
  end

  local dir = vim.fn.fnamemodify(path, ":h")
  local ext = vim.fn.fnamemodify(path, ":e")
  local current = vim.fn.fnamemodify(path, ":t")

  -- Guard: only proceed if the active file follows the YYYY-MM-DD. naming convention.
  if not current:match("^%d%d%d%d%-%d%d%-%d%d%.") then
    return nil, nil
  end

  -- Restrict globbing to the same extension when present to avoid mixing note formats.
  local pattern = ext ~= "" and (dir .. "/*." .. ext) or (dir .. "/*")
  local all = vim.fn.glob(pattern, false, true)
  local files = {}

  for _, file in ipairs(all) do
    local name = vim.fn.fnamemodify(file, ":t")
    if name:match("^%d%d%d%d%-%d%d%-%d%d%.") then
      table.insert(files, file)
    end
  end

  -- Lexicographical sort matches chronological order for YYYY-MM-DD prefixes.
  table.sort(files)

  local idx = nil
  for i, file in ipairs(files) do
    if vim.fn.fnamemodify(file, ":p") == vim.fn.fnamemodify(path, ":p") then
      idx = i
      break
    end
  end

  return files, idx
end

-- Cycles to an adjacent diary entry relative to the current buffer (e.g. -1 for previous, 1 for next).
function M.cycle_diary(delta)
  local bufnr = vim.api.nvim_get_current_buf()
  local files, idx = get_diary_files(bufnr)
  if not files or not idx or #files == 0 then
    vim.notify("Geen diary-bestand met datumformaat (YYYY-MM-DD).", vim.log.levels.WARN)
    return
  end

  -- Wrap around using 0-based modulo arithmetic, then convert back to 1-based Lua indexing.
  local next_idx = ((idx - 1 + delta) % #files) + 1
  if next_idx == idx then
    return
  end

  vim.cmd.edit(vim.fn.fnameescape(files[next_idx]))
end

-- Attach buffer-local navigation keymaps for Vimwiki diary entries.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "vimwiki",
  callback = function(args)
    local path = vim.api.nvim_buf_get_name(args.buf)
    if path:match("[/\\]diary[/\\]%d%d%d%d%-%d%d%-%d%d%.") then
      vim.keymap.set("n", "<C-Up>", function()
        M.cycle_diary(-1)
      end, { buffer = args.buf, silent = true, desc = "Vorige diary-bestand" })

      vim.keymap.set("n", "<C-Down>", function()
        M.cycle_diary(1)
      end, { buffer = args.buf, silent = true, desc = "Volgende diary-bestand" })
    end
  end,
})

return M
