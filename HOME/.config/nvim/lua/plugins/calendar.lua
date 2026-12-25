        -- Calendar VIM-Commands
        -- vim.g.calendar_options = "fdc=2 nonu nornu nowrap"
        vim.g.calendar_options = "fdc=0 nonu nornu nowrap nolist nofoldenable scrolloff=0"
        vim.g.calendar_search_grepprg = "internal"

        -- Diary Location
        vim.g.calendar_diary = vim.fn.expand("$HOME/Wiki/Journal") -- Gelijk aan Vimwiki
        vim.g.calendar_diary_extension = ".wiki"
        vim.g.calendar_diary_filetype = "vimwiki"
        -- vim.g.calendar_diary_list = ""
        -- vim.g.calendar_diary_list_curr_idx = 0

        -- INTERFACE
        vim.g.calendar_navi = "top"
        vim.g.calendar_navi_label = " PREV , today , NEXT "
        vim.g.calendar_mark = "left"

        -- vim.g.calendar_erafmt = ""
        vim.g.calendar_number_of_months = 3
        vim.g.calendar_mruler = "JAN,FEB,MAR,APR,MAY,JUN,JUL,AUG,SEP,OCT,NOV,DEC"
        vim.g.calendar_wruler = "Su Mo Tu We Th Fr Sa"
        vim.g.calendar_weeknm = 5
        vim.g.calendar_datetime = "statusline"
        vim.g.calendar_monday = 1

        vim.g.calendar_focus_today = 1

        -- Schakel standaard "<leader>ca[lL]" mappings uit
        vim.g.calendar_no_mappings = 1

        -- Keybindings voor de kalenderbuffer
        vim.g.calendar_keys = {
            close = "q",
            do_action = "<CR>",
            goto_today = "t",
            show_help = "?",
            redisplay = vim.NIL,
            goto_next_month = ">",
            goto_prev_month = "<",
            goto_next_year = vim.NIL,
            goto_prev_year = vim.NIL,
        }

        -- Highlight-groepen voor weekenddagen
        local hl = vim.api.nvim_set_hl
        hl(0, "CalSaturday", { fg = "#E06C75", bold = true })
        hl(0, "CalSunday", { fg = "#E06C75", bold = true })
        hl(0, "CalNavi", { fg = "#6c7086", bg = "NONE", bold = false })
        hl(0, "CalHeader", { fg = "#a9b0cb", bg = "NONE", bold = false })
        hl(0, "CalRuler", { fg = "#f9e2af", bg = "NONE", bold = false })
        hl(0, "CalToday", { fg = "#181920", bg = "#5FFF5F", bold = true })
        hl(0, "CalMemoPast", { fg = "#6c7086", italic = true })
        hl(0, "CalMemoFuture", { fg = "#181920", bg = "#cccc00", bold = true })

        local cal_memo_ns = vim.api.nvim_create_namespace("calendar_memo_past_future")
        local month_map = {
            JAN = 1, FEB = 2, MAR = 3, APR = 4, MAY = 5, JUN = 6,
            JUL = 7, AUG = 8, SEP = 9, OCT = 10, NOV = 11, DEC = 12,
        }

        local function split_calendar_memo_colors(bufnr)
            bufnr = bufnr or vim.api.nvim_get_current_buf()
            if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].filetype ~= "calendar" then
                return
            end

            vim.api.nvim_buf_clear_namespace(bufnr, cal_memo_ns, 0, -1)

            local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
            local now = os.date("*t")
            local today_num = now.year * 10000 + now.month * 100 + now.day
            local current_year = now.year
            local current_month = now.month

            for row_idx, line in ipairs(lines) do
                local year_token, month_num, mon_token = line:match("(%d%d%d%d)/(%d+)%((%a+)%)")
                if year_token and month_num then
                    current_year = tonumber(year_token) or current_year
                    current_month = tonumber(month_num) or current_month
                else
                    local m_token, y_token = line:match("([A-Z][A-Z][A-Z])[^%d]*(%d%d%d%d)")
                    if m_token and month_map[m_token] then
                        current_month = month_map[m_token]
                        current_year = tonumber(y_token) or current_year
                    end
                end

                local col = 1
                while true do
                    local s, e, day_str = line:find("(%d+)", col)
                    if not s then
                        break
                    end

                    if vim.fn.synIDattr(vim.fn.synID(row_idx, s, 1), "name") == "CalMemo" then
                        local day = tonumber(day_str)
                        local date_num = current_year * 10000 + current_month * 100 + day
                        local target_hl = date_num < today_num and "CalMemoPast" or "CalMemoFuture"

                        local prev_char = line:sub(s - 1, s - 1)
                        if prev_char == "+" then
                            pcall(vim.api.nvim_buf_set_extmark, bufnr, cal_memo_ns, row_idx - 1, s - 2, {
                                end_col = s - 1,
                                conceal = " ",
                                priority = 250,
                            })
                        end

                        pcall(vim.api.nvim_buf_set_extmark, bufnr, cal_memo_ns, row_idx - 1, s - 1, {
                            end_col = e,
                            hl_group = target_hl,
                            priority = 250,
                        })
                    end

                    col = e + 1
                end
                for row_idx, line in ipairs(lines) do
        local col = 1
        while true do
            local star_col = line:find("*", col, true)
            if not star_col then
                break
            end

            pcall(vim.api.nvim_buf_set_extmark, bufnr, cal_memo_ns, row_idx - 1, star_col - 1, {
                end_col = star_col,
                conceal = " ",
                priority = 250,
            })

            col = star_col + 1
        end
    end
            end
        end

        -- Automatisch openen en sluiten van de kalender bij Vimwiki
        local group = vim.api.nvim_create_augroup("VimwikiAutoCalendar", { clear = true })
        local opening_calendar = false

        local function is_wiki_buf(buf)
            if not buf or not vim.api.nvim_buf_is_valid(buf) then
                return false
            end
            local name = vim.api.nvim_buf_get_name(buf)
            if vim.bo[buf].filetype == "markdown" or (name ~= "" and vim.endswith(name:lower(), ".md")) then
                return false
            end
            if vim.bo[buf].filetype == "vimwiki" then
                return true
            end
            local diary_dir = vim.fn.expand("$HOME/Wiki/Journal")
            return name ~= "" and vim.startswith(name, diary_dir) and vim.endswith(name, ".wiki")
        end

        local function has_calendar_window()
            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                if vim.api.nvim_win_is_valid(win) then
                    local buf = vim.api.nvim_win_get_buf(win)
                    if vim.bo[buf].filetype == "calendar" then
                        return true
                    end
                end
            end
            return false
        end

        local function open_calendar_right()
            if opening_calendar or has_calendar_window() then
                return
            end
            if not is_wiki_buf(vim.api.nvim_get_current_buf()) then
                return
            end
            opening_calendar = true

            local wiki_win = vim.api.nvim_get_current_win()
            local prev_splitright = vim.o.splitright

            vim.o.splitright = true
            pcall(vim.cmd, "CalendarVR")
            vim.o.splitright = prev_splitright

            if vim.api.nvim_win_is_valid(wiki_win) then
                vim.api.nvim_set_current_win(wiki_win)
            end

            opening_calendar = false
        end

        local function sync_calendar_with_wiki(closing_buf, closing_win)
            if opening_calendar then
                return
            end

            for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
                if vim.api.nvim_tabpage_is_valid(tab) then
                    local has_visible_wiki = false
                    local cal_wins = {}
                    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
                        if win ~= closing_win and vim.api.nvim_win_is_valid(win) then
                            local b = vim.api.nvim_win_get_buf(win)
                            if vim.bo[b].filetype == "calendar" then
                                table.insert(cal_wins, win)
                            elseif (not closing_buf or b ~= closing_buf) and is_wiki_buf(b) then
                                has_visible_wiki = true
                            end
                        end
                    end
                    if not has_visible_wiki then
                        for _, win in ipairs(cal_wins) do
                            pcall(vim.api.nvim_win_close, win, false)
                        end
                    end
                end
            end
        end

        -- Open bij elk vimwiki-bestand (ook als je terugwisselt vanaf een ander bestand)
        vim.api.nvim_create_autocmd({ "FileType", "BufEnter" }, {
            group = group,
            callback = function(args)
                if is_wiki_buf(args.buf) then
                    vim.schedule(open_calendar_right)
                end
            end,
        })

        -- Sluit zodra er geen zichtbaar vimwiki-venster meer is
        vim.api.nvim_create_autocmd({ "BufDelete", "BufWipeout", "WinClosed", "TabClosed", "BufEnter", "WinEnter" }, {
            group = group,
            callback = function(args)
                local closing = (args.event == "BufDelete" or args.event == "BufWipeout") and args.buf or nil
                vim.schedule(function()
                    if not opening_calendar then
                        sync_calendar_with_wiki(closing)
                    end
                end)
            end,
        })

        -- Sluit de kalender direct vóór het afsluiten van een *.wiki-venster als er geen ander wiki-venster zichtbaar is
        vim.api.nvim_create_autocmd("QuitPre", {
            group = group,
            pattern = "*.wiki",
            callback = function()
                local closing_win = vim.api.nvim_get_current_win()
                sync_calendar_with_wiki(nil, closing_win)
            end,
        })

        vim.api.nvim_create_autocmd("FileType", {
            group = group,
            pattern = "calendar",
            callback = function(args)
                vim.wo.conceallevel = 2
                vim.wo.concealcursor = "nvc"
                split_calendar_memo_colors(args.buf)
                vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "CursorMoved" }, {
                    group = group,
                    buffer = args.buf,
                    callback = function(ev)
                        split_calendar_memo_colors(ev.buf)
                    end,
                })
            end,
        })

        -- Als er al een wiki openstond voordat calendar.lua werd ingeladen, open direct
        if is_wiki_buf(vim.api.nvim_get_current_buf()) then
            vim.schedule(open_calendar_right)
        end
