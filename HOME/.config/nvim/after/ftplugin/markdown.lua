vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.softtabstop = 2

-- Voorkom dat Neovim's standaard comment/list formatoptions dubbel inspringen veroorzaken bij <CR> en o
vim.opt_local.formatoptions:remove({ "r", "o" })

local function get_line_indent(line)
    local leading = line:match("^(%s*)") or ""
    -- Zet tabs om naar spaties op basis van shiftwidth zodat het exact uitlijnt
    local sw = vim.bo.shiftwidth > 0 and vim.bo.shiftwidth or 2
    return leading:gsub("\t", string.rep(" ", sw))
end

local function checkbox_next_line(mode_prefix)
    local line = vim.api.nvim_get_current_line()

    -- Match bijv. "  - [ ] tekst" of "- [x] tekst"
    local bullet, content = line:match("^%s*([%-%*+])%s+%[([ xX])%]%s*(.*)$")
    if not bullet then
        return mode_prefix
    end

    -- Lege checkbox -> maak de huidige regel schoon zodat je uit de lijst kunt stappen
    if content == "" then
        return "<Esc>\"_cc"
    end

    local indent = get_line_indent(line)
    local next_checkbox = indent .. bullet .. " [ ] "

    if mode_prefix == "o" then
        -- Maak eerst een schone lege regel zonder auto-indent en zet dan exact onze prefix neer
        return "o<Esc>\"_cc" .. next_checkbox .. "<Esc>A"
    end

    -- Bij <CR> in insert mode: ga naar nieuwe regel, verwijder eventuele auto-indent van die nieuwe regel en plaats exact next_checkbox
    return "<CR><Esc>\"_cc" .. next_checkbox .. "<Esc>A"
end

vim.keymap.set("i", "<CR>", function()
    return checkbox_next_line("<CR>")
end, { buffer = true, expr = true, desc = "Markdown: nieuwe checkbox bij Enter" })

vim.keymap.set("n", "o", function()
    return checkbox_next_line("o")
end, { buffer = true, expr = true, desc = "Markdown: nieuwe checkbox bij o" })



local function toggle_checkbox()
    local row = vim.api.nvim_win_get_cursor(0)[1]
    local line = vim.api.nvim_get_current_line()

    -- 1. Als er al een checkbox op de regel staat: wissel tussen [ ] en [x]
    local updated, count = line:gsub("^(%s*[%-%*+]%s+%[)([ xX])(%])", function(prefix, state, suffix)
        return prefix .. (state == " " and "x" or " ") .. suffix
    end, 1)

    if count > 0 then
        vim.api.nvim_buf_set_lines(0, row - 1, row, false, { updated })
        return
    end

    -- 2. Als er wel een gewone bullet staat (- tekst): maak er "- [x] tekst" van
    local bullet_updated, bullet_count = line:gsub("^(%s*[%-%*+]%s+)(.*)$", "%1[x] %2", 1)
    if bullet_count > 0 then
        vim.api.nvim_buf_set_lines(0, row - 1, row, false, { bullet_updated })
        return
    end

    -- 3. Als het een gewone tekstregel is: zet er "- [x] " voor (met behoud van inspringing)
    local indent, text = line:match("^(%s*)(.*)$")
    vim.api.nvim_buf_set_lines(0, row - 1, row, false, { indent .. "- [x] " .. text })
end

-- Werkt zowel in Normal mode als in Insert mode
vim.keymap.set({ "n", "i" }, "<C-Space>", toggle_checkbox, {
    buffer = true,
    desc = "Markdown: checkbox aan/uit vinken",
})

local callouts_picker = require('plugins.telescope.markdown_callouts_telescope')
local callouts_path = vim.fn.stdpath('config') .. '/lua/fileLayout/markdown_callouts.txt'

vim.keymap.set('n', '<leader>ft', function()
    callouts_picker.insert_from_file({ filepath = callouts_path })
end, { buffer = true, desc = 'Telescope: Markdown callout invoegen' })
