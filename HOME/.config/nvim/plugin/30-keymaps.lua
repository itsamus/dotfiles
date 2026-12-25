-- ────────╮
-- KEYMAPS │
-- ────────┴────────────────────────────────────────────────────────────────────
-- Table of Contents

-- 0.0.VARS

-- 0.0.1.REMAP-NORMAL-MODE

local nmap = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { desc = desc })
end

-- ─────────────────────────────────────────────────────────────────────────────
-- 0.0.2.REMAP-INSERT-MODE

local imap = function(lhs, rhs, desc)
  vim.keymap.set("i", lhs, rhs, { desc = desc })
end

-- ─────────────────────────────────────────────────────────────────────────────
-- 0.0.3.REMAP-VISUAL-MODE

local vmap = function(lhs, rhs, desc)
  vim.keymap.set("v", lhs, rhs, { desc = desc })
end

-- ─────────────────────────────────────────────────────────────────────────────
-- 0.0.4.REMAP-COMMAND-MODE

local cmap = function(lhs, rhs, desc)
  vim.keymap.set("c", lhs, rhs, { desc = desc })
end

-- ─────────────────────────────────────────────────────────────────────────────
-- 1.LEADER-CLUES

Config = Config or {}
Config.leader_group_clues = {
  { mode = "n", keys = "<Leader>0", desc = "+File_Layout" },
  { mode = "n", keys = "<Leader>f", desc = "+Find" },
  { mode = "n", keys = "<Leader>e", desc = "+Edit" },
  { mode = "n", keys = "<Leader>w", desc = "+Wiki" },
  { mode = "n", keys = "<Leader>w<Leader>", desc = "+Diary" },
}
local nmap_leader = function(suffix, rhs, desc)
  vim.keymap.set("n", "<Leader>" .. suffix, rhs, { desc = desc })
end
local xmap_leader = function(suffix, rhs, desc)
  vim.keymap.set("x", "<Leader>" .. suffix, rhs, { desc = desc })
end
local new_scratch_buffer = function()
  vim.api.nvim_win_set_buf(0, vim.api.nvim_create_buf(true, true))
end

-- ─────────────────────────────────────────────────────────────────────────────
-- 1.1.+File_Layout

-- -- Insert title
---@module 'fileLayout.title'
local function title()
  require("fileLayout.title").addTitle()
end
nmap_leader("00", title, "insert title")

-- -- Insert Seperator
local separator = require("fileLayout.seperator")
vim.api.nvim_create_user_command("InsertSeperator", function()
  separator.insert()
end, {})
nmap_leader("01", ":InsertSeperator<CR>", "insert seperator")
nmap_leader("/", ":nohlsearch<CR>", "Clear search highlight")

-- ─────────────────────────────────────────────────────────────────────────────
-- XMAP_LEADER

-- ─────────────────────────────────────────────────────────────────────────────
-- 1.2.+FIND
nmap_leader("fT", "<Cmd>Telescope<CR>", "Open Telescope")
nmap_leader("ff", "<Cmd>Telescope find_files<CR>", "Find Files")
nmap_leader("fm", "<Cmd>Telescope marks<CR>", "Find Marks")
nmap_leader("fh", "<Cmd>Telescope help_tags<CR>", "HELP")
nmap_leader("fc", function()
  require("plugins.telescope.callouts_no_markdown_telescope").open()
end)

-- ─────────────────────────────────────────────────────────────────────────────
-- 1.3.+Edit
nmap_leader("ee", function()
  require("telescope.builtin").find_files({
    cwd = vim.fn.stdpath("config"),
  })
end, "Edit Neovim")

-- ─────────────────────────────────────────────────────────────────────────────

-- 1.4.+Wiki
nmap_leader("ww", "<Cmd>VimwikiTabIndex<CR>", "Index Wiki")
nmap_leader("ws", "<Cmd>VimwikiUISelect<CR>", "Select and open wiki index")

nmap_leader("w<Leader>i", "<Cmd>VimwikiDiaryGenerateLinks<CR>", "Update diary index links")
nmap_leader("w<Leader>w", "<Cmd>tabnew<CR><Cmd>VimwikiDiaryIndex<CR>", "Open diary index wiki in new tab")
nmap_leader("w<Leader>t", "<Cmd>VimwikiMakeDiaryNote<CR>", "Open today's diary note")
nmap_leader("w<Leader>y", "<Cmd>VimwikiMakeYesterdayDiaryNote<CR>", "Open yesterday's diary note")
nmap_leader("w<Leader>m", "<Cmd>VimwikiMakeTomorrowDiaryNote<CR>", "Open tomorrow's diary note")

nmap_leader("wh", "<Cmd>Vimwiki2HTML<CR>", "Convert current page to HTML")
nmap_leader("whh", "<Cmd>Vimwiki2HTMLBrowse<CR>", "Convert to HTML and open in browser")
nmap_leader("wn", "<Cmd>VimwikiGoto<CR>", "Goto or create wiki page")
nmap_leader("wd", "<Cmd>VimwikiDeleteFile<CR>", "Delete current wiki page")
nmap_leader("wr", "<Cmd>VimwikiRenameFile<CR>", "Rename current wiki page")
nmap_leader("wc", "<Plug>VimwikiColorizeNormal", "Colorize text/selection")
xmap_leader("wc", "<Plug>VimwikiColorize", "Colorize text/selection")

-- ─────────────────────────────────────────────────────────────────────────────
-- -- -- Other Normal Mappings

-- -- -- Don't skip wrapped linen while scrolling.
nmap("<Down>", "gj")
nmap("<Up>", "gk")

-- -- -- Keybond to resize the windowns
nmap("<C-Up>", ":resize +2<CR>")
nmap("<C-Down>", ":resize -2<CR>")
-- nmap("<C-Left>", ":vertical resize -2<CR>")
-- nmap("<C-Right>", ":vertical resize +2<CR>")

-- -- -- insert a dynamic colorcolumn
nmap("cc", require("core.colorcolumn").cycle)

-- -- -- Center when jumping
nmap("n", "nzzzv", "Next search")
nmap("N", "Vzzzv", "Previous search")

-- -- -- Quickly surround a word in " or '
vim.keymap.set("n", "<leader>'", "ysiw'", { remap = true })
vim.keymap.set("n", '<leader>"', 'ysiw"', { remap = true })

-- -- -- Folds
nmap("zO", "zR", "Open all folds")
nmap("zC", "zM", "Close all folds")

nmap("<C-Right>", ":tabNext<CR>", "Go to next tab")
nmap("<C-Left>", ":tabprevious<CR>", "Go to previous tab")

-- -- -- Pull out my TODO file
vim.keymap.set("n", "<leader>P", "<cmd>e ~/1_system_TODOS.md<CR>")

-- nmap("<leader>L", function()
  --     if vim.opt.spelllang:get()[1] == "en" then
  --         -- Schakel over naar Nederlands
  --         vim.opt.spelllang = "nl"
  --         vim.opt.dictionary = "/usr/share/dict/dutch"
  --         vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/nl.utf-8.add"
  --         print("Spelling & Dictionary gewijzigd naar: Nederlands")
  --     else
  --         -- Schakel terug naar Engels
  --         vim.opt.spelllang = "en"
  --         vim.opt.dictionary = "/usr/share/dict/american-english-insane"
  --         vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add"
  --         print("Spelling & Dictionary gewijzigd naar: Engels")
  --     end
  -- end, "Toggle taal (EN/NL) voor spelling en dictionary")

  -- ─────────────────────────────────────────────────────────────────────────────
  -- -- -- Insert Mode Mappings

  imap("<C-a>", "<Home>", "Go to beginning of line")
  imap("<C-e>", "<End>", "Go to end of line")

  -- ─────────────────────────────────────────────────────────────────────────────
  -- -- -- Visual Mode MAppings

  -- -- -- Move selected lines up and down
  vmap("<A-Up>", ":m '<-2<CR>gv=gv")
  vmap("<A-Down>", ":m '>+1<CR>gv=gv")

  -- -- -- Indent selected lines left and right
  vmap("<", "<gv")
  vmap(">", ">gv")

  -- ─────────────────────────────────────────────────────────────────────────────
  -- -- -- Command Mode Mappings

  -- -- -- Sometimes I make a typo...
  cmap("Wq", "wq")
  cmap("Q", "q")

  -- -- -- Quickly show command history
  cmap("<Up>", function()
    if vim.fn.getcmdtype() == ":" then
      vim.schedule(function()
        require("telescope.builtin").command_history({
          results_title = "Command History",
          prompt_title = "",
          selection_caret = " ",
          attach_mappings = function(prompt_bufnr, map)
            local action_state = require("telescope.actions.state")
            local actions = require("telescope.actions")

            -- Overschrijf de default actie (Enter)
            actions.select_default:replace(function()
              local selection = action_state.get_selected_entry()
              actions.close(prompt_bufnr)

              if selection then
                -- Zet het commando op de command-line zonder het direct uit te voeren
                vim.fn.feedkeys(":" .. selection[1], "n")
              end
            end)

            return true
          end,
        })
      end)
      return "<C-c>"
    else
      return "<Up>"
    end
  end, "Open Telescope command history")

  -- vim.keymap.set("c", ":she<CR>", "#!/usr/bin/env -S bash")
  vim.keymap.set("c", "she<CR>", function()
    return "<C-u>call append(0, '#!/usr/bin/env ') | 1 | startinsert!"
  end, { expr = true, desc = "Insert bash shebang and enter insert mode at end of line" })
  -- vim.api.nvim_create_user_command("She", function(opts)
    -- 	local shebang = (opts.args ~= "" and opts.args) or "#!/usr/bin/env -S"
    -- 	vim.api.nvim_buf_set_lines(0, 0, 0, false, { shebang })
    -- end, {
    -- 	nargs = "?",
    -- 	desc = "Insert shebang at line 1",
    -- })
    --
    -- vim.cmd([[
    -- 	cnoreabbrev <expr> she (getcmdtype() == ':' && getcmdline() =~# '^she\s*$') ? 'She' : 'she'
    -- ]])
    -- ─────────────────────────────────────────────────────────────────────────────

    -- -- ────────╮
    -- -- KEYMAPS │
    -- -- ────────┴────────────────────────────────────────────────────────────────────
    -- -- Table of Contents
    --
    -- -- 0.0.VARS
    -- -- 0.0.1.REMAP-NORMAL-MODE
    --
    -- local nmap = function(lhs, rhs, desc)
      --   vim.keymap.set("n", lhs, rhs, { desc = desc })
      -- end
      --
      -- -- ─────────────────────────────────────────────────────────────────────────────
      -- -- 0.0.2.REMAP-INSERT-MODE
      --
      -- local imap = function(lhs, rhs, desc)
        --   vim.keymap.set("i", lhs, rhs, { desc = desc })
        -- end
        --
        -- -- ─────────────────────────────────────────────────────────────────────────────
        -- -- 0.0.3.REMAP-VISUAL-MODE
        --
        -- local vmap = function(lhs, rhs, desc)
          --   vim.keymap.set("v", lhs, rhs, { desc = desc })
          -- end
          --
          -- -- ─────────────────────────────────────────────────────────────────────────────
          -- -- 0.0.4.REMAP-COMMAND-MODE
          --
          -- local cmap = function(lhs, rhs, desc)
            --   vim.keymap.set("c", lhs, rhs, { desc = desc })
            -- end
            --
            -- -- ─────────────────────────────────────────────────────────────────────────────
            -- -- 1.LEADER-CLUES
            --
            -- Config.leader_group_clues = {
              --   { mode = "n", keys = "<Leader>0", desc = "+File_Layout" },
              --   { mode = "n", keys = "<Leader>f", desc = "+Find" },
              --   { mode = "n", keys = "<Leader>e", desc = "+Edit" },
              -- }
              -- local nmap_leader = function(suffix, rhs, desc)
                --   vim.keymap.set("n", "<Leader>" .. suffix, rhs, { desc = desc })
                -- end
                -- local xmap_leader = function(suffix, rhs, desc)
                  --   vim.keymap.set("x", "<Leader>" .. suffix, rhs, { desc = desc })
                  -- end
                  -- local new_scratch_buffer = function()
                    --   vim.api.nvim_win_set_buf(0, vim.api.nvim_create_buf(true, true))
                    -- end
                    --
                    -- -- ─────────────────────────────────────────────────────────────────────────────
                    -- -- 1.1.+File_Layout
                    --
                    -- -- -- Insert title
                    -- ---@module 'fileLayout.title'
                    -- local function title()
                      --   require("fileLayout.title").addTitle()
                      -- end
                      -- nmap_leader("00", title, "insert title")
                      --
                      -- -- -- Insert Seperator
                      -- local separator = require("fileLayout.seperator")
                      -- vim.api.nvim_create_user_command("InsertSeperator", function()
                        --   separator.insert()
                        -- end, {})
                        -- nmap_leader("01", ":InsertSeperator<CR>", "insert seperator")
                        -- nmap_leader("/", ":nohlsearch<CR>", "Clear search highlight")
                        --
                        -- -- ─────────────────────────────────────────────────────────────────────────────
                        -- -- XMAP_LEADER
                        --
                        -- -- ─────────────────────────────────────────────────────────────────────────────
                        -- -- 1.2.+FIND
                        -- nmap_leader("fT", "<Cmd>Telescope<CR>", "Open Telescope")
                        -- nmap_leader("ff", "<Cmd>Telescope find_files<CR>", "Find Files")
                        -- nmap_leader("fm", "<Cmd>Telescope marks<CR>", "Find Marks")
                        -- nmap_leader("fh", "<Cmd>Telescope help_tags<CR>", "HELP")
                        -- nmap_leader("fc", function()
                          --   require("plugins.telescope.callouts_no_markdown_telescope").open()
                          -- end)
                          --
                          -- -- ─────────────────────────────────────────────────────────────────────────────
                          -- -- +Edit
                          -- nmap_leader("ee", function()
                            --   require("telescope.builtin").find_files({
                              --     cwd = vim.fn.stdpath("config"),
                              --   })
                              -- end, "Edit Neovim")
                              -- -- ─────────────────────────────────────────────────────────────────────────────
                              -- -- -- -- Other Normal Mappings
                              --
                              -- -- -- -- Don't skip wrapped linen while scrolling.
                              -- nmap("<Down>", "gj")
                              -- nmap("<Up>", "gk")
                              --
                              -- -- -- -- Keybond to resize the windowns
                              -- nmap("<C-Up>", ":resize +2<CR>")
                              -- nmap("<C-Down>", ":resize -2<CR>")
                              -- -- nmap("<C-Left>", ":vertical resize -2<CR>")
                              -- -- nmap("<C-Right>", ":vertical resize +2<CR>")
                              --
                              -- -- -- -- insert a dynamic colorcolumn
                              -- nmap("cc", require("core.colorcolumn").cycle)
                              --
                              -- -- -- -- Center when jumping
                              -- nmap("n", "nzzzv", "Next search")
                              -- nmap("N", "Vzzzv", "Previous search")
                              --
                              -- -- -- -- Quickly surround a word in " or '
                              -- vim.keymap.set("n", "<leader>'", "ysiw'", { remap = true })
                              -- vim.keymap.set("n", '<leader>"', 'ysiw"', { remap = true })
                              --
                              -- -- -- -- Folds
                              -- nmap("zO", "zR", "Open all folds")
                              -- nmap("zC", "zM", "Close all folds")
                              --
                              -- nmap("<C-Right>", ":tabNext<CR>", "Go to next tab")
                              -- nmap("<C-Left>", ":tabprevious<CR>", "Go to previous tab")
                              --
                              -- -- -- -- Pull out my TODO file
                              -- vim.keymap.set("n", "<leader>P", "<cmd>e ~/1_system_TODOS.md<CR>")
                              --
                              -- -- nmap("<leader>L", function()
                                --   --     if vim.opt.spelllang:get()[1] == "en" then
                                --   --         -- Schakel over naar Nederlands
                                --   --         vim.opt.spelllang = "nl"
                                --   --         vim.opt.dictionary = "/usr/share/dict/dutch"
                                --   --         vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/nl.utf-8.add"
                                --   --         print("Spelling & Dictionary gewijzigd naar: Nederlands")
                                --   --     else
                                --   --         -- Schakel terug naar Engels
                                --   --         vim.opt.spelllang = "en"
                                --   --         vim.opt.dictionary = "/usr/share/dict/american-english-insane"
                                --   --         vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add"
                                --   --         print("Spelling & Dictionary gewijzigd naar: Engels")
                                --   --     end
                                --   -- end, "Toggle taal (EN/NL) voor spelling en dictionary")
                                --
                                --   -- ─────────────────────────────────────────────────────────────────────────────
                                --   -- -- -- Insert Mode Mappings
                                --
                                --   imap("<C-a>", "<Home>", "Go to beginning of line")
                                --   imap("<C-e>", "<End>", "Go to end of line")
                                --
                                --   -- ─────────────────────────────────────────────────────────────────────────────
                                --   -- -- -- Visual Mode MAppings
                                --
                                --   -- -- -- Move selected lines up and down
                                --   vmap("<A-Up>", ":m '<-2<CR>gv=gv")
                                --   vmap("<A-Down>", ":m '>+1<CR>gv=gv")
                                --
                                --   -- -- -- Indent selected lines left and right
                                --   vmap("<", "<gv")
                                --   vmap(">", ">gv")
                                --
                                --   -- ─────────────────────────────────────────────────────────────────────────────
                                --   -- -- -- Command Mode Mappings
                                --
                                --   -- -- -- Sometimes I make a typo...
                                --   cmap("Wq", "wq")
                                --   cmap("Q", "q")
                                --
                                --   -- -- -- Quickly show command history
                                --   cmap("<Up>", function()
                                  --     if vim.fn.getcmdtype() == ":" then
                                  --       vim.schedule(function()
                                    --         require("telescope.builtin").command_history({
                                      --           results_title = "Command History",
                                      --           prompt_title = "",
                                      --           selection_caret = " ",
                                      --           attach_mappings = function(prompt_bufnr, map)
                                        --             local action_state = require("telescope.actions.state")
                                        --             local actions = require("telescope.actions")
                                        --
                                        --             -- Overschrijf de default actie (Enter)
                                        --             actions.select_default:replace(function()
                                          --               local selection = action_state.get_selected_entry()
                                          --               actions.close(prompt_bufnr)
                                          --
                                          --               if selection then
                                          --                 -- Zet het commando op de command-line zonder het direct uit te voeren
                                          --                 vim.fn.feedkeys(":" .. selection[1], "n")
                                          --               end
                                          --             end)
                                          --
                                          --             return true
                                          --           end,
                                          --         })
                                          --       end)
                                          --       return "<C-c>"
                                          --     else
                                          --       return "<Up>"
                                          --     end
                                          --   end, "Open Telescope command history")
                                          --
                                          --   -- vim.keymap.set("c", ":she<CR>", "#!/usr/bin/env -S bash")
                                          --   vim.keymap.set("c", "she<CR>", function()
                                            --     return "<C-u>call append(0, '#!/usr/bin/env -S ') | 1 | startinsert!"
                                            --   end, { expr = true, desc = "Insert bash shebang and enter insert mode at end of line" })
                                            --   -- vim.api.nvim_create_user_command("She", function(opts)
                                              --     -- 	local shebang = (opts.args ~= "" and opts.args) or "#!/usr/bin/env -S"
                                              --     -- 	vim.api.nvim_buf_set_lines(0, 0, 0, false, { shebang })
                                              --     -- end, {
                                              --     -- 	nargs = "?",
                                              --     -- 	desc = "Insert shebang at line 1",
                                              --     -- })
                                              --     --
                                              --     -- vim.cmd([[
                                              --     -- 	cnoreabbrev <expr> she (getcmdtype() == ':' && getcmdline() =~# '^she\s*$') ? 'She' : 'she'
                                              --     -- ]])
                                              --     -- ─────────────────────────────────────────────────────────────────────────────



-- local function smart_bash_comment()
--   local row = vim.api.nvim_win_get_cursor(0)[1]
--   local line = vim.api.nvim_get_current_line()
--   local indent = line:match("^%s*") or ""
--
--   -- Strip eventuele prefixen zoals sudo, env of VAR=val voor het commando
--   local cmd_part = line:gsub("^%s*", "")
--   cmd_part = cmd_part:gsub("^sudo%s+", ""):gsub("^env%s+", "")
--   while cmd_part:match("^[%w_]+=%S+%s+") do
--     cmd_part = cmd_part:gsub("^[%w_]+=%S+%s+", "")
--   end
--   local cmd = cmd_part:match("^([%w_%-%.]+)")
--
--   local gnu_coreutils = {
--     -- Bestanden & mappen
--     ls = "Bestanden en mappen weergeven",
--     cp = "Bestanden of mappen kopiëren",
--     mv = "Bestanden of mappen verplaatsen of hernoemen",
--     rm = "Bestanden of mappen verwijderen",
--     mkdir = "Map(pen) aanmaken",
--     rmdir = "Lege map(pen) verwijderen",
--     touch = "Leeg bestand aanmaken of tijdstempel bijwerken",
--     ln = "Hard link of symlink aanmaken",
--     chmod = "Rechten van bestand(en) aanpassen",
--     chown = "Eigenaar/groep van bestand(en) aanpassen",
--     chgrp = "Groep van bestand(en) aanpassen",
--     stat = "Metadata/status van bestand opvragen",
--     mktemp = "Tijdelijk bestand of map aanmaken",
--     install = "Bestanden kopiëren en rechten instellen",
--     -- Tekst & streams
--     cat = "Bestandsinhoud tonen of samenvoegen",
--     tac = "Bestandsinhoud in omgekeerde regelvolgorde tonen",
--     head = "Eerste regels van invoer tonen",
--     tail = "Laatste regels van invoer tonen",
--     wc = "Regels, woorden of bytes tellen",
--     cut = "Kolommen/velden uit regels knippen",
--     paste = "Regels horizontaal samenvoegen",
--     tr = "Tekens vertalen, vervangen of verwijderen",
--     sort = "Regels sorteren",
--     uniq = "Opeenvolgende dubbele regels filteren of tellen",
--     comm = "Twee gesorteerde bestanden regel voor regel vergelijken",
--     join = "Regels op gemeenschappelijk veld samenvoegen",
--     tee = "Output naar stdout én bestand(en) schrijven",
--     fmt = "Tekst opmaken tot vaste regelbreedte",
--     fold = "Lange regels afbreken op opgegeven breedte",
--     nl = "Regelnummers toevoegen",
--     od = "Bestand in octale/hexadecimale weergave tonen",
--     split = "Bestand opsplitsen in delen",
--     -- Paden, datum & omgeving
--     basename = "Bestandsnaam uit pad halen",
--     dirname = "Mapnaam uit pad halen",
--     realpath = "Volledig genormaliseerd pad bepalen",
--     readlink = "Doel van symlink tonen",
--     date = "Datum of tijd opvragen/formatteren",
--     sleep = "Wachten voor opgegeven duur",
--     env = "Omgevingsvariabelen tonen of commando met omgeving draaien",
--     printenv = "Waarde van omgevingsvariabele tonen",
--     whoami = "Huidige gebruikersnaam tonen",
--     id = "Gebruikers- en groeps-ID's tonen",
--     uname = "Systeem- en kernelinformatie tonen",
--     df = "Beschikbare schijfruimte tonen",
--     du = "Schijfgebruik van mappen/bestanden berekenen",
--     -- Zoeken & verwerken (vaak in dezelfde workflow gebruikt)
--     find = "Bestanden zoeken op pad, naam of eigenschappen",
--     xargs = "Standaardinvoer omzetten naar commando-argumenten",
--     grep = "Patronen zoeken in tekst of invoer",
--     sed = "Stream-editor voor tekstbewerking",
--     awk = "Patroon- en kolomverwerking",
--   }
--
--   local lines = {}
--   if line:match("^%s*source%s+") or line:match("^%s*%.%s+") then
--     lines = { indent .. "# TODO: beschrijf welke omgeving of helper hier wordt geladen" }
--   elseif line:match("^%s*if%s+") then
--     lines = { indent .. "# TODO: beschrijf de voorwaarde voor deze tak" }
--   elseif line:match("^%s*case%s+") then
--     lines = { indent .. "# TODO: beschrijf waarop dit case-blok matcht" }
--   elseif line:match("^%s*function%s+") or line:match("^%s*[%w_]+%s*%(%)") then
--     lines = { indent .. "# TODO: beschrijf wat deze functie doet, argumenten en returnwaarde" }
--   elseif cmd and gnu_coreutils[cmd] then
--     lines = {
--       indent .. "# ---------------------------------------------------------------------------",
--       indent .. "# Tool: " .. cmd .. " (" .. gnu_coreutils[cmd] .. ")",
--       indent .. "# Invoer/Opties: TODO",
--       indent .. "# Uitvoer/Effect: TODO",
--       indent .. "# ---------------------------------------------------------------------------",
--     }
--   else
--     lines = { indent .. "# TODO: " }
--   end
--
--   vim.api.nvim_buf_set_lines(0, row - 1, row - 1, false, lines)
--   vim.api.nvim_win_set_cursor(0, { row + #lines - 1, #lines[#lines] })
-- end
--
-- vim.keymap.set("n", "<leader>ZZ", smart_bash_comment, { desc = "Genereer Bash commentaar" })


--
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
