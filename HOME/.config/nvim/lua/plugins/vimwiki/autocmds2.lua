local M = {}

local function find_header_bounds(buf)
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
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

  if first_sep and second_sep then
    return first_sep, second_sep
  end
  return nil, nil
end

local function filter_toc_entries(toc_lines)
  local filtered = {}

  for _, line in ipairs(toc_lines) do
    local is_empty_anchor = line:match("^%s*-%s+%[%[#|") ~= nil
    local is_created_anchor = line:match("^%s*-%s+%[%[#created%s*:") ~= nil

    if not (is_empty_anchor or is_created_anchor) then
      table.insert(filtered, line)
    end
  end

  return filtered
end

local function extract_toc_block(lines, header_end)
  for i = 1, #lines do
    local line = lines[i]
    if line:match("^=+%s*.-%s*=+$") or line:match("^#+%s+.+") or line:match("^%s*[%*%-]%s+%[%[") then
      if not header_end or i <= header_end then
        local start_idx = i
        local end_idx = i
        while end_idx < #lines do
          local nxt = lines[end_idx + 1]
          if nxt:match("^=+%s*.-%s*=+$")
            or nxt:match("^#+%s+.+")
            or nxt:match("^%s*[%*%-]%s+")
            or nxt:match("^%s*$")
          then
            end_idx = end_idx + 1
          else
            break
          end
        end

        while end_idx > start_idx and lines[end_idx]:match("^%s*$") do
          end_idx = end_idx - 1
        end

        local block = {}
        for j = start_idx, end_idx do
          table.insert(block, lines[j])
        end
        return start_idx, end_idx, block
      end
    end
  end
  return nil, nil, nil
end

local function move_toc_below_header(buf)
  local _, header_end = find_header_bounds(buf)
  if not header_end then
    return
  end

  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  local start_idx, end_idx, toc_lines = extract_toc_block(lines, header_end)
  if not start_idx or not toc_lines then
    return
  end

  toc_lines = filter_toc_entries(toc_lines)

  local remove_end = end_idx
  while remove_end < #lines and lines[remove_end + 1]:match("^%s*$") do
    remove_end = remove_end + 1
  end

  if start_idx == 1 then
    vim.api.nvim_buf_set_lines(buf, 0, remove_end, false, {})
  else
    vim.api.nvim_buf_set_lines(buf, start_idx - 1, remove_end, false, {})
  end

  local after_remove = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  if #after_remove > 0 and after_remove[1]:match("^%s*$") then
    vim.api.nvim_buf_set_lines(buf, 0, 1, false, {})
  end

  local _, new_header_end = find_header_bounds(buf)
  if not new_header_end then
    return
  end

  local current_lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
  local payload = {}

  if current_lines[new_header_end + 1] ~= "" then
    table.insert(payload, "")
  end

  for _, l in ipairs(toc_lines) do
    table.insert(payload, l)
  end

  if current_lines[new_header_end + 1] ~= "" then
    table.insert(payload, "")
  end

  vim.api.nvim_buf_set_lines(buf, new_header_end, new_header_end, false, payload)
end

function M.setup()
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "vimwiki",
    callback = function(args)
      vim.api.nvim_buf_create_user_command(args.buf, "WikiTOC", function()
        local buf = args.buf
        local win = vim.api.nvim_get_current_win()
        local first_sep, second_sep = find_header_bounds(buf)
        local saved_header_lines = nil

        if first_sep and second_sep and second_sep > first_sep + 1 then
          saved_header_lines = vim.api.nvim_buf_get_lines(buf, first_sep, second_sep - 1, false)
          local blank_lines = {}
          for _ = 1, #saved_header_lines do
            table.insert(blank_lines, "")
          end
          vim.api.nvim_buf_set_lines(buf, first_sep, second_sep - 1, false, blank_lines)

          local target_line = math.min(second_sep + 1, vim.api.nvim_buf_line_count(buf))
          vim.api.nvim_win_set_cursor(win, { target_line, 0 })
        end

        vim.cmd("VimwikiTOC")

        vim.schedule(function()
          if not vim.api.nvim_buf_is_valid(buf) then
            return
          end

          if saved_header_lines then
            local cur_first, cur_second = find_header_bounds(buf)
            if cur_first and cur_second and (cur_second - cur_first - 1) == #saved_header_lines then
              vim.api.nvim_buf_set_lines(buf, cur_first, cur_second - 1, false, saved_header_lines)
            end
          end

          move_toc_below_header(buf)
        end)
      end, { desc = "Insert VimwikiTOC below header while ignoring header contents" })
    end,
  })
end

M.setup()

return { name = "autocmds2" }

-- local M = {}
--
-- local function find_header_bounds(buf)
--   local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
--   local sep = string.rep("-", 80)
--   local first_sep, second_sep = nil, nil
--
--   for i, line in ipairs(lines) do
--     if line == sep then
--       if not first_sep then
--         first_sep = i
--       elseif not second_sep then
--         second_sep = i
--         break
--       end
--     end
--   end
--
--   if first_sep and second_sep then
--     return first_sep, second_sep
--   end
--   return nil, nil
-- end
--
-- local function filter_toc_entries(toc_lines)
--   local filtered = {}
--   local removed_count = 0
--
--   for _, line in ipairs(toc_lines) do
--     local is_empty_anchor = line:match("^%s*-%s+%[%[#|%]%]$") ~= nil
--     local is_created_anchor = line:match("^%s*-%s+%[%[#created%s*:.*%]%]$") ~= nil
--
--     if removed_count < 2 and (is_empty_anchor or is_created_anchor) then
--       removed_count = removed_count + 1
--     else
--       table.insert(filtered, line)
--     end
--   end
--
--   return filtered
-- end
--
-- local function extract_toc_block(lines, header_end)
--   for i = 1, #lines do
--     local line = lines[i]
--     if line:match("^=+%s*.-%s*=+$") or line:match("^#+%s+.+") or line:match("^%s*[%*%-]%s+%[%[") then
--       if not header_end or i <= header_end then
--         local start_idx = i
--         local end_idx = i
--         while end_idx < #lines do
--           local nxt = lines[end_idx + 1]
--           if nxt:match("^=+%s*.-%s*=+$")
--             or nxt:match("^#+%s+.+")
--             or nxt:match("^%s*[%*%-]%s+")
--             or nxt:match("^%s*$")
--           then
--             end_idx = end_idx + 1
--           else
--             break
--           end
--         end
--
--         while end_idx > start_idx and lines[end_idx]:match("^%s*$") do
--           end_idx = end_idx - 1
--         end
--
--         local block = {}
--         for j = start_idx, end_idx do
--           table.insert(block, lines[j])
--         end
--         return start_idx, end_idx, block
--       end
--     end
--   end
--   return nil, nil, nil
-- end
--
-- local function move_toc_below_header(buf)
--   local _, header_end = find_header_bounds(buf)
--   if not header_end then
--     return
--   end
--
--   local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
--   local start_idx, end_idx, toc_lines = extract_toc_block(lines, header_end)
--   if not start_idx or not toc_lines then
--     return
--   end
--
--   toc_lines = filter_toc_entries(toc_lines)
--
--   local remove_end = end_idx
--   while remove_end < #lines and lines[remove_end + 1]:match("^%s*$") do
--     remove_end = remove_end + 1
--   end
--
--   if start_idx == 1 then
--     vim.api.nvim_buf_set_lines(buf, 0, remove_end, false, {})
--   else
--     vim.api.nvim_buf_set_lines(buf, start_idx - 1, remove_end, false, {})
--   end
--
--   local after_remove = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
--   if #after_remove > 0 and after_remove[1]:match("^%s*$") then
--     vim.api.nvim_buf_set_lines(buf, 0, 1, false, {})
--   end
--
--   local _, new_header_end = find_header_bounds(buf)
--   if not new_header_end then
--     return
--   end
--
--   local current_lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
--   local payload = {}
--
--   if current_lines[new_header_end + 1] ~= "" then
--     table.insert(payload, "")
--   end
--
--   for _, l in ipairs(toc_lines) do
--     table.insert(payload, l)
--   end
--
--   if current_lines[new_header_end + 1] ~= "" then
--     table.insert(payload, "")
--   end
--
--   vim.api.nvim_buf_set_lines(buf, new_header_end, new_header_end, false, payload)
-- end
--
-- function M.setup()
--   vim.api.nvim_create_autocmd("FileType", {
--     pattern = "vimwiki",
--     callback = function(args)
--       vim.api.nvim_buf_create_user_command(args.buf, "WikiTOC", function()
--         local buf = args.buf
--         local win = vim.api.nvim_get_current_win()
--         local first_sep, second_sep = find_header_bounds(buf)
--         local saved_header_lines = nil
--
--         if first_sep and second_sep and second_sep > first_sep + 1 then
--           saved_header_lines = vim.api.nvim_buf_get_lines(buf, first_sep, second_sep - 1, false)
--           local blank_lines = {}
--           for _ = 1, #saved_header_lines do
--             table.insert(blank_lines, "")
--           end
--           vim.api.nvim_buf_set_lines(buf, first_sep, second_sep - 1, false, blank_lines)
--
--           local target_line = math.min(second_sep + 1, vim.api.nvim_buf_line_count(buf))
--           vim.api.nvim_win_set_cursor(win, { target_line, 0 })
--         end
--
--         vim.cmd("VimwikiTOC")
--
--         vim.schedule(function()
--           if not vim.api.nvim_buf_is_valid(buf) then
--             return
--           end
--
--           if saved_header_lines then
--             local cur_first, cur_second = find_header_bounds(buf)
--             if cur_first and cur_second and (cur_second - cur_first - 1) == #saved_header_lines then
--               vim.api.nvim_buf_set_lines(buf, cur_first, cur_second - 1, false, saved_header_lines)
--             end
--           end
--
--           move_toc_below_header(buf)
--         end)
--       end, { desc = "Insert VimwikiTOC below header while ignoring header contents" })
--     end,
--   })
-- end
--
-- M.setup()
--
-- return { name = "autocmds2" }
