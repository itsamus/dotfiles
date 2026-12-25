local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local conf = require("telescope.config").values
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")
local comment_helper = require("core.detect_comment")

local M = {}

--- Leest de regels uit callouts_no_markdown.txt
--- @return string[]
local function read_callouts()
    local path = vim.fn.stdpath("config") .. "/lua/fileLayout/callouts_no_markdown.txt"
    if vim.fn.filereadable(path) == 0 then
        vim.notify("Callouts bestand niet gevonden: " .. path, vim.log.levels.WARN)
        return {}
    end

    local lines = {}
    for line in io.lines(path) do
        if vim.trim(line) ~= "" then
            table.insert(lines, line)
        end
    end
    return lines
end

--- Formateert een regel met de commentstring uit detect_comment.lua
--- @param text string
--- @return string
local function format_with_comment(text)
    local fmt = comment_helper.addComment()
    if fmt:find("%%s") then
        return string.format(fmt, text)
    end
    return fmt .. " " .. text
end

--- Opent de Telescope picker voor callouts
function M.open()
    local callouts = read_callouts()
    if vim.tbl_isempty(callouts) then
        return
    end

    -- Leg de oorspronkelijke buffer en cursor vast vóór Telescope opent/sluit
    local target_win = vim.api.nvim_get_current_win()
    local target_buf = vim.api.nvim_win_get_buf(target_win)
    local cursor_row = vim.api.nvim_win_get_cursor(target_win)[1]

    pickers
        .new({}, {
            prompt_title = "Callouts",
            finder = finders.new_table({
                results = callouts,
            }),
            sorter = conf.generic_sorter({}),
            attach_mappings = function(prompt_bufnr, _)
                actions.select_default:replace(function()
                    local selection = action_state.get_selected_entry()
                    actions.close(prompt_bufnr)

                    if not selection or not selection[1] then
                        return
                    end

                    -- Bereken commentstring in context van de doelbuffer
                    local commented_line
                    vim.api.nvim_buf_call(target_buf, function()
                        commented_line = format_with_comment(selection[1])
                    end)

                    if not vim.api.nvim_buf_is_valid(target_buf) then
                        return
                    end

                    vim.api.nvim_buf_set_lines(target_buf, cursor_row, cursor_row, false, { commented_line })

                    if vim.api.nvim_win_is_valid(target_win) then
                        vim.api.nvim_win_set_cursor(target_win, { cursor_row + 1, #commented_line })
                    end
                end)
                return true
            end,
        })
        :find()
end

return M
