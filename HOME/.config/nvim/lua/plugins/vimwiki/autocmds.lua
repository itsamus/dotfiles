local M = {}

-- 1.Wiki-File-Header
function M.setup()
  local group = vim.api.nvim_create_augroup("VimwikiHeader", { clear = true })

  vim.api.nvim_create_autocmd("BufNewFile", {
    group = group,
    pattern = "*.wiki",
    callback = function(args)
      if not vim.api.nvim_buf_is_valid(args.buf) then
        return
      end

      local existing = vim.api.nvim_buf_get_lines(args.buf, 0, -1, false)
      if #existing > 1 or (#existing == 1 and existing[1] ~= "") then
        return
      end

      local name = vim.api.nvim_buf_get_name(args.buf)
      local full_path = name ~= "" and vim.fn.fnamemodify(name, ":p") or (vim.fn.getcwd() .. "/nieuw.wiki")
      local filename = vim.fn.fnamemodify(full_path, ":t")
      if filename == "index.wiki" then
        return
      end

      local folder = vim.fn.fnamemodify(full_path, ":h"):gsub("\\", "/")
      local rel_folder = folder:match(".*/Wiki/(.+)$")
      local source_link = rel_folder and ("[[/" .. rel_folder .. "/|Wiki/" .. rel_folder .. "]]") or "[[/|Wiki]]"

      local sep = string.rep("-", 80)
      local created = os.date("%Y%m%d %H:%M")

      local lines = {
        sep,
        " Title     :  " .. filename,
        " Status    :  -",
        " Deadline  :  -",
        " Source    :  " .. source_link,
        " Tags      :  -",
        " Created   :  " .. created,
        sep,
        "",
      }

      vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, lines)

      if vim.api.nvim_get_current_buf() == args.buf then
        vim.api.nvim_win_set_cursor(0, { #lines, 0 })
      end
    end,
  })
end

M.setup()

return { name = "autocmds" }

-- local M = {}
--
-- -- 1.Wiki-File-Header
-- function M.setup()
--   local group = vim.api.nvim_create_augroup("VimwikiHeader", { clear = true })
--
--   vim.api.nvim_create_autocmd("BufNewFile", {
--     group = group,
--     pattern = "*.wiki",
--     callback = function(args)
--       if not vim.api.nvim_buf_is_valid(args.buf) then
--         return
--       end
--
--       local existing = vim.api.nvim_buf_get_lines(args.buf, 0, -1, false)
--       if #existing > 1 or (#existing == 1 and existing[1] ~= "") then
--         return
--       end
--
--       local name = vim.api.nvim_buf_get_name(args.buf)
--       local full_path = name ~= "" and vim.fn.fnamemodify(name, ":p") or (vim.fn.getcwd() .. "/nieuw.wiki")
--       local filename = vim.fn.fnamemodify(full_path, ":t")
--       if filename == "index.wiki" then
--         return
--       end
--
--       local folder = vim.fn.fnamemodify(full_path, ":h"):gsub("\\", "/")
--       local rel_folder = folder:match(".*/Wiki/(.+)$")
--       local source_link = rel_folder and ("[[/" .. rel_folder .. "/|Wiki/" .. rel_folder .. "]]") or "[[/|Wiki]]"
--
--       local sep = string.rep("-", 80)
--       local created = os.date("%Y%m%d %H:%M")
--
--       local lines = {
--         sep,
--         " tite      :  " .. filename,
--         " status    :  -",
--         " deadline  :  -",
--         " source    :  " .. source_link,
--         " tags      :  -",
--         " created   :  " .. created,
--         sep,
--         "",
--       }
--
--       vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, lines)
--
--       if vim.api.nvim_get_current_buf() == args.buf then
--         vim.api.nvim_win_set_cursor(0, { #lines, 0 })
--       end
--     end,
--   })
-- end
--
--
-- return M
-- -- local M = {}
-- --
-- -- function M.setup()
-- --   local group = vim.api.nvim_create_augroup("VimwikiHeader", { clear = true })
-- --
-- --   vim.api.nvim_create_autocmd("BufNewFile", {
-- --     group = group,
-- --     pattern = "*.wiki",
-- --     callback = function(args)
-- --       if not vim.api.nvim_buf_is_valid(args.buf) then
-- --         return
-- --       end
-- --
-- --       local existing = vim.api.nvim_buf_get_lines(args.buf, 0, -1, false)
-- --       if #existing > 1 or (#existing == 1 and existing[1] ~= "") then
-- --         return
-- --       end
-- --
-- --       local name = vim.api.nvim_buf_get_name(args.buf)
-- --       local full_path = name ~= "" and vim.fn.fnamemodify(name, ":p") or (vim.fn.getcwd() .. "/nieuw.wiki")
-- --       local filename = vim.fn.fnamemodify(full_path, ":t")
-- --       local folder = vim.fn.fnamemodify(full_path, ":h"):gsub("\\", "/")
-- --       local rel_folder = folder:match(".*/Wiki/(.+)$")
-- --       local source_link = rel_folder and ("[[/" .. rel_folder .. "/|Wiki/" .. rel_folder .. "]]") or "[[/|Wiki]]"
-- --
-- --       local sep = string.rep("-", 80)
-- --       local created = os.date("%Y%m%d %H:%M")
-- --
-- --       local lines = {
-- --         sep,
-- --         " tite      :  " .. filename,
-- --         " status    :  -",
-- --         " deadline  :  -",
-- --         " source    :  " .. source_link,
-- --         " tags      :  -",
-- --         " created   :  " .. created,
-- --         sep,
-- --         "",
-- --       }
-- --
-- --       vim.api.nvim_buf_set_lines(args.buf, 0, -1, false, lines)
-- --
-- --       if vim.api.nvim_get_current_buf() == args.buf then
-- --         vim.api.nvim_win_set_cursor(0, { #lines, 0 })
-- --       end
-- --     end,
-- --   })
-- -- end
-- --
-- -- M.setup()
-- --
-- -- return M
