local M = {}

local function get_diary_files(bufnr)
  local path = vim.api.nvim_buf_get_name(bufnr)
  if path == "" then
    return nil, nil
  end

  local dir = vim.fn.fnamemodify(path, ":h")
  local ext = vim.fn.fnamemodify(path, ":e")
  local current = vim.fn.fnamemodify(path, ":t")

  if not current:match("^%d%d%d%d%-%d%d%-%d%d%.") then
    return nil, nil
  end

  local pattern = ext ~= "" and (dir .. "/*." .. ext) or (dir .. "/*")
  local all = vim.fn.glob(pattern, false, true)
  local files = {}

  for _, file in ipairs(all) do
    local name = vim.fn.fnamemodify(file, ":t")
    if name:match("^%d%d%d%d%-%d%d%-%d%d%.") then
      table.insert(files, file)
    end
  end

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

function M.cycle_diary(delta)
  local bufnr = vim.api.nvim_get_current_buf()
  local files, idx = get_diary_files(bufnr)
  if not files or not idx or #files == 0 then
    vim.notify("Geen diary-bestand met datumformaat (YYYY-MM-DD).", vim.log.levels.WARN)
    return
  end

  local next_idx = ((idx - 1 + delta) % #files) + 1
  if next_idx == idx then
    return
  end

  vim.cmd.edit(vim.fn.fnameescape(files[next_idx]))
end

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


-- vim.keymap.set('n', '<leader>wa', function()
--     local dir = "/home/itsamus/Wiki/0_INBOX"
--
--     if vim.fn.isdirectory(dir) == 0 then
--         print("DIR DOES NOT EXIST: " .. dir)
--         return
--     end
--
--     local handle = vim.loop.fs_scandir(dir)
--     local max_num = 0
--
--     if handle then
--         while true do
--             local name = vim.loop.fs_scandir_next(handle)
--             if not name then break end
--
--             -- Matcht nummers vooraan zoals 1_261206_0512.wiki
--             local num = name:match("^(%d+)_%d%d%d%d%d%d_%d%d%d%d%.wiki$")
--             if num then
--                 max_num = math.max(max_num, tonumber(num))
--             end
--         end
--     end
--
--     local next_num = max_num + 1
--     if next_num > 9999 then
--         print("MAX LIMIT OF 9999 HAS BEEN REACHED")
--         return
--     end
--
--     local timestamp = os.date("%y%m%d_%I%M")
--     local filename = string.format("%d_%s.wiki", next_num, timestamp)
--     local filepath = dir .. "/" .. filename
--
--     vim.cmd("edit " .. vim.fn.fnameescape(filepath))
--     if vim.fn.filereadable(filepath) == 0 or (vim.fn.line("$") == 1 and vim.fn.getline(1) == "") then
--         local date = os.date("%y-%m-%d  %H:%M")
--         local template = {
--             "---------------------------------------------",
--             " created  :  " .. date,
--             "---------------------------------------------",
--             ">",
--             "> ",
--         }
--         vim.api.nvim_buf_set_lines(0, 0, -1, false, template)
--     end
-- end, { desc = "New timestamped .wiki file" })
