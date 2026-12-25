local now = Config.now
local now_if_args = Config.now_if_args
local later = Config.later

local add = vim.pack.add
-- ───────────────╮
-- 40-plugins.lua │
-- ───────────────┴─────────────────────────────────────────────────────────────
-- Table Of Contents

-- 1.NOW
-- 1.1.Colorizer

now(function()
    add({
        { src = "https://github.com/brenoprata10/nvim-highlight-colors" },
    })
    require("plugins.highlight-colors")
end)


-- ─────────────────────────────────────────────────────────────────────────────

now(function()
    add({
        { src = "https://github.com/Mitch1000/backpack.nvim" },
    })
end)

now(function()
    add({
        { src = "https://github.com/RRethy/base16-nvim" },
    })
end)

now(function()
    add({
        { src = "https://github.com/cocopon/iceberg.vim" },
    })
    -- vim.cmd.colorscheme("iceberg")
end)

now(function()
    add({
        { src = "https://github.com/slugbyte/lackluster.nvim" },
    })
    -- vim.cmd.colorscheme("lackluster")
end)
    -- vim.cmd.colorscheme("minimum")

-- ─────────────────────────────────────────────────────────────────────────────
-- 1.2.Webdevicons

now(function()
    add({
        { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    })
    require("plugins.webdivicons")
end)



-- ─────────────────────────────────────────────────────────────────────────────
-- 1.3.SNACKS(dashboard)

now(function()
    add({
        { src = "https://github.com/folke/snacks.nvim" },
    })
    require("plugins.dashboard")
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 2.NOW_IF_ARGS

-- 2.1.TREESITTER

now_if_args(function()
    -- Define hook to update tree-sitter parsers after plugin is updated
    local ts_update = function()
        vim.cmd("TSUpdate")
    end
    Config.on_packchanged("nvim-treesitter", { "update" }, ts_update, ":TSUpdate")

    add({
        "https://github.com/nvim-treesitter/nvim-treesitter",
        "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
    })

    -- Define languages which will have parsers installed and auto enabled
    -- After changing this, restart Neovim once to install necessary parsers. Wait
    -- for the installation to finish before opening a file for added language(s).
    local languages = {
        "awk",
        "bash",
        "bibtex",
        "c",
        "c3",
        "c_sharp",
        "cmake",
        "comment",
        "cooklang",
        "desktop",
        "devicetree",
        "css",
        "diff",
        "editorconfig",
        "embedded_template",
        "git_config",
        "git_rebase",
        "gitattributes",
        "gitignore",
        -- "gitcommit",
        "gpg",
        "haskell",
        "haskell_persistent",
        "html",
        -- "latex",
        "html_tags",
        "http",
        -- "hyperlang",
        "idl",
        "ini",
        "java",
        "javadoc",
        "javascript",
        "jq",
        "jsdoc",
        "json",
        "json5",
        "jsonnet",
        "just",
        "kconfig",
        "lua",
        "luadoc",
        "luap",
        "make",
        "markdown",
        "markdown_inline",
        "passwd",
        "php",
        "php_only",
        "phpdoc",
        "printf",
        "properties",
        "pug",
        "python",
        "ql",
        "qmldir",
        "qmljs",
        "readline",
        "regex",
        "requirements",
        "rust",
        "scss",
        "ssh_config",
        "superhtml",
        "svelte",
        "systemtap",
        "todotxt",
        "toml",
        "todotxt",
        -- "typescipt",
        "vim",
        "vimdoc",
        "xcompose",
        "xml",
        "xresources",
        "yaml",
        "xresources",
        "zig",
        "kitty",
        -- These are already pre-installed with Neovim. Used as an example.
        -- Add here more languages with which you want to use tree-sitter
        -- To see available languages:
        -- - Execute `:=require('nvim-treesitter').get_available()`
        -- - Visit 'SUPPORTED_LANGUAGES.md' file at
        --   https://github.com/nvim-treesitter/nvim-treesitter/blob/main
    }
    local isnt_installed = function(lang)
        return #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) == 0
    end
    local to_install = vim.tbl_filter(isnt_installed, languages)
    if #to_install > 0 then
        require("nvim-treesitter").install(to_install)
    end

    -- Enable tree-sitter after opening a file for a target language
    local filetypes = {}
    for _, lang in ipairs(languages) do
        for _, ft in ipairs(vim.treesitter.language.get_filetypes(lang)) do
            table.insert(filetypes, ft)
        end
    end
    local ts_start = function(ev)
        vim.treesitter.start(ev.buf)
    end
    Config.new_autocmd("FileType", filetypes, ts_start, "Start tree-sitter")
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.LATER

-- 3.1.MINI's

-- 3.1.1.Clues
later(function()
    add({
        { src = "https://github.com/nvim-mini/mini.clue" },
    })
    require("plugins.mini.clue")
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.1.2.Align

later(function()
    add({
        { src = "https://github.com/nvim-mini/mini.align" },
    })
    require("plugins.mini.align")
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.2.VIM-SURROUND

later(function()
    add({
        { src = "https://github.com/tpope/vim-surround" },
    })
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.3.Telescope

later(function()
    add({
        { src = "https://github.com/nvim-lua/plenary.nvim" },
        { src = "https://github.com/nvim-telescope/telescope.nvim" },
        { src = "https://github.com/nvim-telescope/telescope-fzy-native.nvim" },
        { src = "https://github.com/debugloop/telescope-undo.nvim" },
        { src = "https://github.com/nvim-telescope/telescope-file-browser.nvim" },
    })
    require("plugins.telescope")
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.4.Render-Markdown

later(function()
    add({
        { src = "https://github.com/meanderingprogrammer/render-markdown.nvim" },
    })
    require("plugins.markdown")
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.5.VIMWIKI

later(function()
    require("plugins.vimwiki")
    require("plugins.calendar")
    add({
        { src = "https://github.com/vimwiki/vimwiki" },
        { src = "https://github.com/mattn/calendar-vim" },
    })
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.6.FLASH

later(function()
    add({
        { src = "https://github.com/folke/flash.nvim" }
    })
    require("plugins.flash")
end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.7.ZEN-MODE

later(function()
    add({
        { src = "https://github.com/folke/zen-mode.nvim" },
        { src = "https://github.com/folke/twilight.nvim" },
    })
    require("plugins.zen")
end)


-- ─────────────────────────────────────────────────────────────────────────────

-- later(function()
--   add({
--     { src = "https://github.com/L3MON4D3/LuaSnip" },
--     { src = "https://github.com/saghen/blink.cmp" },
--     { src = "https://github.com/rafamadriz/friendly-snippets" },
--   })
--   require("plugins.completion")
-- end)


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.8.NEOGEN

-- later(function()
    --     add({
        --         { src = "https://github.com/danymat/neogen" },
        --     })
        --     require("plugins.neogen")
        -- end)




        -- 4. LSP

        -- later(function()
            -- 	add({
                -- 		{ src = "https://github.com/neovim/nvim-lspconfig" },
                -- 		{ src = "https://github.com/mason-org/mason.nvim" },
                -- 		{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
                -- 		{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
                -- 		{ src = "https://github.com/mfussenegger/nvim-lint" },
                -- 		{ src = "https://github.com/stevearc/conform.nvim" },
                -- 		{ src = "https://github.com/rafamadriz/friendly-snippets" },
                --         { src = 'https://github.com/L3MON4D3/LuaSnip' },
                --         {
                    --     src = "https://github.com/saghen/blink.cmp",
                    --     version = vim.version.range("^1"),
                    --   },
                    --
                    -- 	})
                    -- 	require("LSP.full-setup")
                    -- end)
                    -- 1. Plugins installeren en laden via de native vim.pack manager
                    -- vim.pack.add({
                    --     'https://github.com/rafamadriz/friendly-snippets',
                    --     {
                    --         src = 'https://github.com/saghen/blink.cmp',
                    --         version = vim.version.range('1.*'),
                    --     },
                    -- })
                    --
                    -- 2. Configuratie aanroepen via de standaard setup-functie
                    ---@module 'blink.cmp'
                    ---@type blink.cmp.Config
                    -- require('blink.cmp').setup({
                    --     -- 'default' (aanbevolen) voor mappings vergelijkbaar met ingebouwde completions (C-y om te accepteren)
                    --     -- 'super-tab' voor mappings vergelijkbaar met vscode (tab om te accepteren)
                    --     -- 'enter' voor enter om te accepteren
                    --     -- 'none' voor geen mappings
                    --     keymap = { preset = 'default' },
                    --
                    --     appearance = {
                    --         -- 'mono' (standaard) voor 'Nerd Font Mono' of 'normal' voor 'Nerd Font'
                    --         nerd_font_variant = 'mono',
                    --     },
                    --
                    --     -- Documentatie-popup alleen tonen wanneer handmatig geopend
                    --     completion = { documentation = { auto_show = false } },
                    --
                    --     -- Standaardlijst van ingeschakelde providers
                    --     sources = {
                    --         default = { 'lsp', 'path', 'snippets', 'buffer' },
                    --     },
                    --
                    --     -- Rust fuzzy matcher voor betere prestaties en typefout-tolerantie
                    --     fuzzy = { implementation = 'prefer_rust_with_warning' },
                    -- })




                    -- later(function()
                        --     require("plugins.vimdoge.doge")
                        --     add({
                            --         { src = "https://github.com/kkoomen/vim-doge" },
                            --     })
                            --     if vim.bo.filetype ~= "" then
                            --         vim.cmd("filetype detect")
                            --         vim.cmd("set filetype=" .. vim.bo.filetype)
                            --     end
                            -- end)


later(function()
    local build_jsregexp = function(ev)
        local path = ev and ev.data and ev.data.path
        if not path then
            return
        end
        if vim.fn.executable("make") == 0 then
            vim.notify("Cannot build LuaSnip jsregexp: 'make' not found", vim.log.levels.WARN)
            return
        end
        vim.system({ "make", "install_jsregexp" }, { cwd = path }, function(res)
            if res.code ~= 0 then
                vim.schedule(function()
                    vim.notify(
                        "Failed to build LuaSnip jsregexp: " .. (res.stderr or ""),
                        vim.log.levels.WARN
                    )
                end)
            end
        end)
    end
    Config.on_packchanged("LuaSnip", { "install", "update" }, build_jsregexp, "Build jsregexp for LuaSnip")

    add({
        { src = "https://github.com/L3MON4D3/LuaSnip" },
        { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
        { src = "https://github.com/rafamadriz/friendly-snippets" },
    })
    local ok, err = pcall(require, "plugins.completions")
    if not ok then
        vim.notify("Failed to load plugins.completion: " .. tostring(err), vim.log.levels.ERROR)
    end
end)

-- now_if_args(function()
--   require("plugins.doge")
--   add({
--     { src = "https://github.com/kkoomen/vim-doge" },
--   })
-- end)

-- local ls = require("luasnip")
-- local s = ls.snippet
-- local t = ls.text_node
-- local i = ls.insert_node
--
-- local gnu_coreutils = {
--   -- Bestanden & mappen
--   ls = "Bestanden en mappen weergeven",
--   cp = "Bestanden of mappen kopiëren",
--   mv = "Bestanden of mappen verplaatsen of hernoemen",
--   rm = "Bestanden of mappen verwijderen",
--   mkdir = "Map(pen) aanmaken",
--   rmdir = "Lege map(pen) verwijderen",
--   touch = "Leeg bestand aanmaken of tijdstempel bijwerken",
--   ln = "Hard link of symlink aanmaken",
--   chmod = "Rechten van bestand(en) aanpassen",
--   chown = "Eigenaar/groep van bestand(en) aanpassen",
--   chgrp = "Groep van bestand(en) aanpassen",
--   stat = "Metadata/status van bestand opvragen",
--   mktemp = "Tijdelijk bestand of map aanmaken",
--   install = "Bestanden kopiëren en rechten instellen",
--   -- Tekst & streams
--   cat = "Bestandsinhoud tonen of samenvoegen",
--   tac = "Bestandsinhoud in omgekeerde regelvolgorde tonen",
--   head = "Eerste regels van invoer tonen",
--   tail = "Laatste regels van invoer tonen",
--   wc = "Regels, woorden of bytes tellen",
--   cut = "Kolommen/velden uit regels knippen",
--   paste = "Regels horizontaal samenvoegen",
--   tr = "Tekens vertalen, vervangen of verwijderen",
--   sort = "Regels sorteren",
--   uniq = "Opeenvolgende dubbele regels filteren of tellen",
--   comm = "Twee gesorteerde bestanden regel voor regel vergelijken",
--   join = "Regels op gemeenschappelijk veld samenvoegen",
--   tee = "Output naar stdout én bestand(en) schrijven",
--   fmt = "Tekst opmaken tot vaste regelbreedte",
--   fold = "Lange regels afbreken op opgegeven breedte",
--   nl = "Regelnummers toevoegen",
--   od = "Bestand in octale/hexadecimale weergave tonen",
--   split = "Bestand opsplitsen in delen",
--   -- Paden, datum & omgeving
--   basename = "Bestandsnaam uit pad halen",
--   dirname = "Mapnaam uit pad halen",
--   realpath = "Volledig genormaliseerd pad bepalen",
--   readlink = "Doel van symlink tonen",
--   date = "Datum of tijd opvragen/formatteren",
--   sleep = "Wachten voor opgegeven duur",
--   env = "Omgevingsvariabelen tonen of commando met omgeving draaien",
--   printenv = "Waarde van omgevingsvariabele tonen",
--   whoami = "Huidige gebruikersnaam tonen",
--   id = "Gebruikers- en groeps-ID's tonen",
--   uname = "Systeem- en kernelinformatie tonen",
--   df = "Beschikbare schijfruimte tonen",
--   du = "Schijfgebruik van mappen/bestanden berekenen",
--   -- Zoeken & verwerken
--   find = "Bestanden zoeken op pad, naam of eigenschappen",
--   xargs = "Standaardinvoer omzetten naar commando-argumenten",
--   grep = "Patronen zoeken in tekst of invoer",
--   sed = "Stream-editor voor tekstbewerking",
--   awk = "Patroon- en kolomverwerking",
-- }
--
-- local function build_bash_comment_snippet()
--   local line = vim.api.nvim_get_current_line()
--   local indent = line:match("^%s*") or ""
--
--   local cmd_part = line:gsub("^%s*", "")
--   cmd_part = cmd_part:gsub("^sudo%s+", ""):gsub("^env%s+", "")
--   while cmd_part:match("^[%w_]+=%S+%s+") do
--     cmd_part = cmd_part:gsub("^[%w_]+=%S+%s+", "")
--   end
--   local cmd = cmd_part:match("^([%w_%-%.]+)")
--
--   local nodes
--
--   if line:match("^%s*source%s+") or line:match("^%s*%.%s+") then
--     nodes = {
--       t(indent .. "# "),
--       i(1, "TODO: beschrijf welke omgeving of helper hier wordt geladen"),
--     }
--   elseif line:match("^%s*if%s+") then
--     nodes = {
--       t(indent .. "# "),
--       i(1, "TODO: beschrijf de voorwaarde voor deze tak"),
--     }
--   elseif line:match("^%s*case%s+") then
--     nodes = {
--       t(indent .. "# "),
--       i(1, "TODO: beschrijf waarop dit case-blok matcht"),
--     }
--   elseif line:match("^%s*function%s+") or line:match("^%s*[%w_]+%s*%(%)") then
--     nodes = {
--       t(indent .. "# "),
--       i(1, "TODO: beschrijf wat deze functie doet, argumenten en returnwaarde"),
--     }
--   elseif cmd and gnu_coreutils[cmd] then
--     nodes = {
--       t({
--         indent .. "# ---------------------------------------------------------------------------",
--         indent .. "# Tool: " .. cmd .. " (" .. gnu_coreutils[cmd] .. ")",
--         indent .. "# Invoer/Opties: ",
--       }),
--       i(1, "TODO"),
--       t({
--         "",
--         indent .. "# Uitvoer/Effect: ",
--       }),
--       i(2, "TODO"),
--       t({
--         "",
--         indent .. "# ---------------------------------------------------------------------------",
--       }),
--     }
--   else
--     nodes = {
--       t(indent .. "# "),
--       i(1, "TODO"),
--     }
--   end
--
--   return s({ trig = "smart_bash_comment", dscr = "Contextueel Bash-commentaar" }, nodes)
-- end
--
-- local function smart_bash_comment()
--   local row = vim.api.nvim_win_get_cursor(0)[1]
--   local snip = build_bash_comment_snippet()
--
--   -- Nieuwe regel boven de huidige regel openen en daar de snippet uitvouwen
--   vim.api.nvim_buf_set_lines(0, row - 1, row - 1, false, { "" })
--   vim.api.nvim_win_set_cursor(0, { row, 0 })
--   ls.snip_expand(snip)
-- end
--
-- vim.keymap.set("n", "<leader>ZZ", smart_bash_comment, { desc = "Genereer Bash commentaar (LuaSnip)" })
