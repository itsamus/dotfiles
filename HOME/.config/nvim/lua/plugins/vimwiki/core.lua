-- ─────────╮
-- core.lua │
-- ─────────┴───────────────────────────────────────────────────────────────────
-- Table of Contents

-- 1.Basic Settings
vim.g.vimwiki_list = {
    {
        global_ext = 0,
        schemes_web = { "https", "file", "git", "ssh", "fish", "sftp" },
        vimwiki_menu = "Vimwiki",
        path = vim.env.HOME .. "/Wiki",
        exclude_files = { "" },
        html_filename_parameterization = 0,
        name = "⌐['°₃°]┘",
        index = "ROOT",
        syntax = "default",
        ext = ".wiki",
        auto_toc = 0,
        toc_header = "Table of Contents",
        toc_header_level = 6,
        toc_link_format = 1,
        auto_tags = 1,
        auto_generate_tags = 1,
        list_margin = 0,
        links_space_char = "_",
        ignore_newline = 1,
        text_ignore_newline = 1,
        rx_todo = "\\C\\<\\%(TODO\\|DONE\\|PENDING\\|HOLD\\)\\>",
        hl_cb_checked = 0,
        bullet_types = { "-", "*", "+" },
        cycle_bullets = 1,
        listsyms = " .oX",
        listsym_rejected = "╳",
        listsym_propagate = 1,
        blockquote_markers = ">",
        maxhi = 1,
        nested_syntaxes = {
            bash = "bash",
            c = "c",
            cpp = "cpp",
            css = "css",
            go = "go",
            html = "html",
            java = "java",
            javascript = "javascript",
            json = "json",
            lua = "lua",
            markdown = "markdown",
            python = "python",
            rust = "rust",
            sh = "sh",
            sql = "sql",
            vim = "vim",
            xml = "xml",
            zsh = "zsh",
        },
    },
}


-- Inbox update logica
-- local function update_wiki_inbox()
--     local dir = "/home/itsamus/Wiki/0_INBOX"
--     local index_path = dir .. "/index.wiki"
--     local root_path = "/home/itsamus/Wiki/ROOT.wiki"
--
--     if vim.fn.isdirectory(dir) == 0 then return end
--
--     local handle = vim.loop.fs_scandir(dir)
--     local files = {}
--
--     if handle then
--         while true do
--             local name = vim.loop.fs_scandir_next(handle)
--             if not name then break end
--             if name:match("_MSG_.*%.wiki$") then
--                 table.insert(files, name)
--             end
--         end
--     end
--
--     table.sort(files, function(a, b)
--         local num_a = tonumber(a:match("^(%d+)")) or 0
--         local num_b = tonumber(b:match("^(%d+)")) or 0
--         return num_a < num_b
--     end)
--
--     local total_msgs = #files
--
--     local inbox_lines = { "# Inbox Messages", "" }
--     for _, file in ipairs(files) do
--         table.insert(inbox_lines, string.format("- [[%s]]", file))
--     end
--
--     local inbox_file = io.open(index_path, "w")
--     if inbox_file then
--         inbox_file:write(table.concat(inbox_lines, "\n"))
--         inbox_file:close()
--     end
--
--     local root_file = io.open(root_path, "r")
--     if root_file then
--         local content = root_file:read("*a")
--         root_file:close()
--
--         content = content:gsub("== INBOX ==%s*%([%d]*%)", "== INBOX ==")
--         local updated_content = content:gsub("(== INBOX ==)", "%1 (" .. total_msgs .. ")")
--
--         if updated_content ~= content then
--             local write_root = io.open(root_path, "w")
--             if write_root then
--                 write_root:write(updated_content)
--                 write_root:close()
--             end
--         end
--     end
-- end
--
-- vim.api.nvim_create_autocmd({ "BufWritePost", "FocusGained", "VimEnter" }, {
--     callback = function()
--         local current_file = vim.fn.expand("%:p")
--         if current_file:find("/home/itsamus/Wiki", 1, true) == 1 then
--             update_wiki_inbox()
--         end
--     end,
-- })
--
-- vim.api.nvim_create_user_command("UpdateInbox", update_wiki_inbox, {})

return { name = "core" }
