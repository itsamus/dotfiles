local html_opts = require("html")
-- local calendar_opts = require("calendar")
for key, value in pairs(html_opts) do
    -- Vimwiki verwacht in Neovim/Vim dat deze opties beginnen met 'vimwiki_'
    vim.g["vimwiki_" .. key] = value
end

vim.g.vimwiki_list = {
	{
		global_ext = 0,
		schemes_web = { "https", "file", ..., "git", "ssh", "fish", "sftp" },
		vimwiki_menu = "Vimwiki",
		-- use_calendar = 1,
		-- calendar_action = "vimwiki#diary#calendar_action",

		path = vim.env.HOME .. "/Wiki",
		exclude_files = { "" },
		html_filename_parameterization = 0,
		name = "⌐['°₃°]┘",
		index = "ROOT",
		syntax = "default",
		ext = ".wiki",
		auto_toc = 1,
		toc_header = "Table of Contents",
		toc_header_level = 6,
		toc_link_format = 1,
		auto_tags = 1,
		auto_generate_tags = 1,
		list_margin = 0,
		links_space_char = "_",
		ignore_newline = 1,
		text_ignore_newline = 1,
		-- rx_todo = "\\%$^",
		rx_todo = "\\C\\<\\%(TODO\\|DONE\\|PENDING\\|HOLD\\)\\>",
		hl_cb_checked = 0,
		bullet_types = { "-", "*", "+" },
		cycle_bullets = 1,
		listsyms = " .oX",
		listsym_rejected = "╳",
		listsym_propogate = 1,
		blockquote_markers = ">",
		maxhi = 1,
		-- color_dic = {
		--     "",
		-- },
		nested_syntaxes = {
			python = "python",
			javascript = "javascript",
			rust = "rust",
			go = "go",
			cpp = "cpp",
			c = "c",
			java = "java",
			sh = "sh",
			bash = "bash",
			zsh = "zsh",
			lua = "lua",
			html = "html",
			css = "css",
			xml = "xml",
			json = "json",
			lua = "lua",
			sql = "sql",
			markdown = "markdown",
			vim = "vim",
		},

		diary_rel_path = "Journal",
		diary_index = "index",
		auto_diary_index = 1,
		diary_header = "Daily Log",
		diary_sort = "desc",
		diary_caption_level = 6,
		diary_frequency = "daily",
		diary_start_week_day = "monday",
		-- rss_name = "EGG.rss",
		-- rss_max_items = 10,
		-- bese_url = "",

		-- path_html = vim.env.HOME .. "/Wiki/html",
		-- -- auto_export = 1 is to automaticly generate a html file for a saved wiki.
		-- -- auto_export = 1,
		--
		-- -- Each template could look like: >
		-- --     <html>
		-- --     <head>
		-- --         <link rel="Stylesheet" type="text/css" href="%root_path%style.css" />
		-- --         <title>%title%</title>
		-- --         <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
		-- --     </head>
		-- --     <body>
		-- --         <div class="content">
		-- --         %content%
		-- --         </div>
		-- --         <p><small>Page created on %date%</small></p>
		-- --     </body>
		-- --     </html>
		-- --
		-- -- where
		-- --   `%title%` is replaced by a wiki page name or by a |vimwiki-title|
		-- --   `%date%` is replaced with the current date or by |vimwiki-date|
		-- --   `%root_path%` is replaced by a count of ../ for pages buried in subdirs:
		-- --     if you have wikilink [[dir1/dir2/dir3/my page in a subdir]] then
		-- --     `%root_path%` is replaced by '../../../'.
		-- --   `%wiki_path%` Path to current wiki-file.` The file path to the current wiki
		-- --     file. For example, if you are on page a/b.wiki %wiki-path% contains
		-- --     "a/b.wiki". Mostly useful if you want to link the to raw wiki page from
		-- --     the rendered version.
		-- --
		-- --   `%content%` is replaced by a wiki file content.
		-- --
		-- --
		-- -- The default template will be applied to all wiki pages unless a page specifies
		-- -- a template. Consider you have wiki page named 'Maxim.wiki' and you want apply
		-- -- 'person.html' template to it. Just add: >
		-- --  %template person
		-- -- to that page.
		-- template_path = vim.env.HOME .. "/Templates/Wiki",
		-- template_default = "default",
		-- template_ext = ".html",
		-- --         Description~
		-- -- The full path to a user-provided script that converts a wiki page to HTML.
		-- -- Vimwiki calls the provided |vimwiki-option-custom_wiki2html| script from the
		-- -- command-line, using |:!| invocation.
		-- --
		-- -- The following arguments, in this order, are passed to the script:
		-- --
		-- -- 1. force : [0/1] overwrite an existing file
		-- -- 2. syntax : the syntax chosen for this wiki
		-- -- 3. extension : the file extension for this wiki
		-- -- 4. output_dir : the full path of the output directory
		-- -- 5. input_file : the full path of the wiki page
		-- -- 6. css_file : the full path of the css file for this wiki
		-- -- 7. template_path : the full path to the wiki's templates
		-- -- 8. template_default : the default template name
		-- -- 9. template_ext : the extension of template files
		-- -- 10. root_path : a count of ../ for pages buried in subdirs
		-- --     For example, if you have wikilink [[dir1/dir2/dir3/my page in a subdir]]
		-- --     then this argument is '../../../'.
		-- -- 11. custom_args : custom arguments that will be passed to the conversion
		-- --     (can be defined in g:vimwiki_list as 'custom_wiki2html_args' parameter,
		-- --     see |vimwiki-option-custom_wiki2html_args|)
		-- --     script.
		-- --
		-- -- Options 7-11 are experimental and may change in the future.  If any of these
		-- -- parameters is empty, a hyphen "-" is passed to the script in its place.
		-- --
		-- -- For an example and further instructions, refer to the following script:
		-- --
		-- --   $VIMHOME/autoload/vimwiki/customwiki2html.sh
		-- --
		-- -- An alternative converter was developed by Jason6Anderson, and can
		-- -- be located at https://github.com/vimwiki-backup/vimwiki/issues/384
		-- --
		-- -- To use the internal wiki2html converter, use an empty string (the default).
		-- custom_wiki2html = vim.env.HOME .. "/Documents/scripts/vimwiki2html.sh",
		-- -- custom_wiki2html_args = "--citeproc",
		--
		-- css_name = "style.css",
		--
		-- template_date_format = "%Y-%m-%d",
		--
		-- yaml_metadata_block = {
		-- 	{ "^---$", "^\\%(---\\|\\.\\.\\$" },
		-- },
	},
}
vim.api.nvim_create_autocmd("FileType", {
	pattern = "vimwiki",
	callback = function()
		vim.opt_local.foldmethod = "expr"
		vim.opt_local.foldexpr = "getline(v:lnum)=~/^#\\+?\\s/E1"
	end,
})

vim.g.vimwiki_key_mappings = {
	all = 0,
}

vim.keymap.set('n', '<leader>wa', function()
    -- Fixed directory for your INBOX
    local dir = "/home/itsamus/Wiki/0_INBOX"

    -- Check if the directory exists
    if vim.fn.isdirectory(dir) == 0 then
        print("DIR DOES NOT EXIST: " .. dir)
        return
    end

    -- Scan the INBOX directory for existing files
    local handle = vim.loop.fs_scandir(dir)
    local max_num = 0

    if handle then
        while true do
            local name, type = vim.loop.fs_scandir_next(handle)
            if not name then break end

            -- Look for files starting with a number followed by _MSG_
            local num = name:match("^(%d+)_MSG_")
            if num then
                max_num = math.max(max_num, tonumber(num))
            end
        end
    end

    local next_num = max_num + 1
    if next_num > 9999 then
        print("MAX LIMIT OF 9999 HAS BEEN REACHED")
        return
    end

    -- Dutch month abbreviations
    local months = {
        ["01"] = "jan", ["02"] = "feb", ["03"] = "mrt", ["04"] = "apr",
        ["05"] = "mei", ["06"] = "jun", ["07"] = "jul", ["08"] = "aug",
        ["09"] = "sep", ["10"] = "okt", ["11"] = "nov", ["12"] = "dec"
    }

    local month_num = os.date("%m")
    local day = os.date("%d")
    local month_str = months[month_num] or month_num

    -- Combine into format like "okt25"
    local date_str = month_str .. day

    -- Construct filename and full filepath
    local filename = string.format("%d_MSG_%s.wiki", next_num, date_str)
    local filepath = dir .. "/" .. filename

    -- Open the new file in Neovim
    vim.cmd("edit " .. vim.fn.fnameescape(filepath))
if vim.fn.filereadable(filepath) == 0 or vim.fn.line("$") == 1 and vim.fn.getline(1) == "" then
        local title = vim.fn.expand("%:t:r") -- Bestandsnaam zonder extensie
        local date = os.date("%H:%M %Y-%m-%d")    -- Huidige datum
        local template = {
            "---",
            "date: " .. date,
            "tags: :",
            "---",
            "",
            "",
        }
        vim.api.nvim_buf_set_lines(0, 0, -1, false, template)
    end
end, { desc = "New MSG.wiki file" })

-- vim.api.nvim_create_autocmd("BufWritePost", {
--     pattern = "/home/itsamus/Wiki/0_INBOX/*_MSG_*.wiki",
--     callback = function()
--         local dir = "/home/itsamus/Wiki/0_INBOX"
--         local index_path = dir .. "/index.wiki"
--
--         -- Scan the directory for all _MSG_ files
--         local handle = vim.loop.fs_scandir(dir)
--         local files = {}
--
--         if handle then
--             while true do
--                 local name, type = vim.loop.fs_scandir_next(handle)
--                 if not name then break end
--
--                 -- Match files ending in .wiki and containing _MSG_
--                 if name:match("_MSG_.*%.wiki$") then
--                     table.insert(files, name)
--                 end
--             end
--         end
--
--         -- Sort files numerically based on the prefix number
--         table.sort(files, function(a, b)
--             local num_a = tonumber(a:match("^(%d+)")) or 0
--             local num_b = tonumber(b:match("^(%d+)")) or 0
--             return num_a < num_b
--         end)
--
--         -- Prepare the content for index.wiki
--         local lines = {
--             "# Inbox Messages",
--             ""
--         }
--         for _, file in ipairs(files) do
--             -- Create a Vimwiki link for each file (e.g., - [[1_MSG_okt25.wiki]])
--             table.insert(lines, string.format("- [[%s]]", file))
--         end
--
--         -- Write the updated list to index.wiki
--         local file = io.open(index_path, "w")
--         if file then
--             file:write(table.concat(lines, "\n"))
--             file:close()
--         end
--     end,
-- })

local function update_wiki_inbox()
    local dir = "/home/itsamus/Wiki/0_INBOX"
    local index_path = dir .. "/index.wiki"
    local root_path = "/home/itsamus/Wiki/ROOT.wiki"

    if vim.fn.isdirectory(dir) == 0 then return end

    -- Scan de map voor alle _MSG_ bestanden
    local handle = vim.loop.fs_scandir(dir)
    local files = {}

    if handle then
        while true do
            local name, type = vim.loop.fs_scandir_next(handle)
            if not name then break end

            if name:match("_MSG_.*%.wiki$") then
                table.insert(files, name)
            end
        end
    end

    -- Sorteer bestanden numeriek
    table.sort(files, function(a, b)
        local num_a = tonumber(a:match("^(%d+)")) or 0
        local num_b = tonumber(b:match("^(%d+)")) or 0
        return num_a < num_b
    end)

    local total_msgs = #files

    -- 1. Update 0_INBOX/index.wiki
    local inbox_lines = {
        "# Inbox Messages",
        ""
    }
    for _, file in ipairs(files) do
        table.insert(inbox_lines, string.format("- [[%s]]", file))
    end

    local inbox_file = io.open(index_path, "w")
    if inbox_file then
        inbox_file:write(table.concat(inbox_lines, "\n"))
        inbox_file:close()
    end

    -- 2. Update ROOT.wiki
    local root_file = io.open(root_path, "r")
    if root_file then
        local content = root_file:read("*a")
        root_file:close()
        
        -- Verwijder *elke* bestaande teller achter INBOX (ongeacht welk getal er stond)
        content = content:gsub("== INBOX ==%s*%([%d]*%)", "== INBOX ==")

        -- Voeg de juiste nieuwe teller toe achter INBOX
        local updated_content = content:gsub(
            "(== INBOX ==)",
            "%1 (" .. total_msgs .. ")"
        )

        if updated_content ~= content then
            local write_root = io.open(root_path, "w")
            if write_root then
                write_root:write(updated_content)
                write_root:close()
            end
        end
    end
end

-- Koppel aan gebeurtenissen
vim.api.nvim_create_autocmd({ "BufWritePost", "FocusGained", "VimEnter" }, {
    callback = function()
        local current_file = vim.fn.expand("%:p")
        if current_file:find("/home/itsamus/Wiki", 1, true) == 1 then
            update_wiki_inbox()
        end
    end,
})

vim.api.nvim_create_user_command("UpdateInbox", update_wiki_inbox, {})
