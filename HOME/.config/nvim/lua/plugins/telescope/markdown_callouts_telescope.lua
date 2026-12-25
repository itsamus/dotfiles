local M = {}

--- Leest regels uit een bestand; valt terug op een lege tabel als het bestand nog niet bestaat.
---@param filepath string
---@return string[]
local function read_lines(filepath)
  if vim.fn.filereadable(filepath) == 0 then
    vim.notify('Bestand niet gevonden: ' .. filepath, vim.log.levels.WARN)
    return {}
  end
  return vim.fn.readfile(filepath)
end

--- Opent een Telescope picker met de inhoud van het bestand en voegt de gekozen regel in.
---@param opts? { filepath?: string }
function M.insert_from_file(opts)
  opts = opts or {}
  local pickers = require('telescope.pickers')
  local finders = require('telescope.finders')
  local conf = require('telescope.config').values
  local actions = require('telescope.actions')
  local action_state = require('telescope.actions.state')

  local filepath = opts.filepath
    or (vim.fn.stdpath('config') .. '/lua/fileLayout/markdown_callouts.txt')
  local lines = read_lines(filepath)

  -- Lege regels en eventuele afsluitende enkele aanhalingstekens overslaan/opschonen
  local entries = {}
  for _, line in ipairs(lines) do
    local cleaned = line:gsub("'$", '')
    if cleaned ~= '' then
      table.insert(entries, cleaned)
    end
  end

  pickers.new(opts, {
    prompt_title = 'Markdown Callouts',
    finder = finders.new_table({
      results = entries,
    }),
    sorter = conf.generic_sorter(opts),
    attach_mappings = function(prompt_bufnr, _)
      actions.select_default:replace(function()
        local selection = action_state.get_selected_entry()
        actions.close(prompt_bufnr)

        if selection and selection.value then
          vim.api.nvim_put({ selection.value }, 'l', true, true)
        end
      end)
      return true
    end,
  }):find()
end

return M
