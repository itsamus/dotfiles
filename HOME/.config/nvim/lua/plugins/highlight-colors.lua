require("nvim-highlight-colors").setup({
    ---Render style
    ---@usage 'background'|'foreground'|'virtual'
    render = 'background',

    ---Set virtual symbol (requires render to be set to 'virtual')
    virtual_symbol = '■',

    ---Set virtual symbol suffix (defaults to '')
    virtual_symbol_prefix = '',

    ---Set virtual symbol suffix (defaults to ' ')
    virtual_symbol_suffix = ' ',

    ---Set virtual symbol position()
    ---@usage 'inline'|'eol'|'eow'
    ---inline mimics VS Code style
    ---eol stands for `end of column` - Recommended to set `virtual_symbol_suffix = ''` when used.
    ---eow stands for `end of word` - Recommended to set `virtual_symbol_prefix = ' ' and virtual_symbol_suffix = ''` when used.
    virtual_symbol_position = 'inline',

    ---Highlight hex colors, e.g. '#FFFFFF'
    enable_hex = true,

    ---Highlight short hex colors e.g. '#fff'
    enable_short_hex = true,

    ---Highlight rgb colors, e.g. 'rgb(0 0 0)'
    enable_rgb = true,

    ---Highlight hsl colors, e.g. 'hsl(150deg 30% 40%)'
    enable_hsl = true,

    ---Highlight ansi colors, e.g '\033[0;34m'
    enable_ansi = true,

    ---Highlight xterm 256 (8bit) colors, e.g '\033[38;5;118m'
    enable_xterm256 = true,

    ---Highlight xterm True Color (24bit) colors, e.g '\033[38;2;118;64;90m'
    enable_xtermTrueColor = true,

    -- Highlight hsl colors without function, e.g. '--foreground: 0 69% 69%;'
    enable_hsl_without_function = true,

    ---Highlight CSS variables, e.g. 'var(--testing-color)'
        enable_var_usage = true,

        ---Highlight named colors, e.g. 'green'
        enable_named_colors = true,

        ---Highlight tailwind colors, e.g. 'bg-blue-500'
        enable_tailwind = false,

        ---Set custom colors
        ---Label must be properly escaped with '%' to adhere to `string.gmatch`
        --- :help string.gmatch
        custom_colors = {},

        -- Exclude filetypes or buftypes from highlighting e.g. 'exclude_buftypes = {'text'}'
        exclude_filetypes = {},
        exclude_buftypes = {},
        -- Exclude buffer from highlighting e.g. 'exclude_buffer = function(bufnr) return vim.fn.getfsize(vim.api.nvim_buf_get_name(bufnr)) > 1000000 end'
        exclude_buffer = function(bufnr) end,
    })

    local ns = vim.api.nvim_create_namespace("color_256_extmarks")
    local hl_cache = {}

    local base_16 = {
        [0] = "#000000", [1] = "#800000", [2] = "#008000", [3] = "#808000",
        [4] = "#000080", [5] = "#800080", [6] = "#008080", [7] = "#c0c0c0",
        [8] = "#808080", [9] = "#ff0000", [10] = "#00ff00", [11] = "#ffff00",
        [12] = "#0000ff", [13] = "#ff00ff", [14] = "#00ffff", [15] = "#ffffff",
    }
    local cube_levels = { 0, 95, 135, 175, 215, 255 }

    local function code_to_hex(code)
        if code >= 0 and code <= 15 then
            return base_16[code]
        elseif code >= 16 and code <= 231 then
            local idx = code - 16
            local r = cube_levels[math.floor(idx / 36) + 1]
            local g = cube_levels[math.floor((idx % 36) / 6) + 1]
            local b = cube_levels[(idx % 6) + 1]
            return string.format("#%02x%02x%02x", r, g, b)
        elseif code >= 232 and code <= 255 then
            local gray = 8 + 10 * (code - 232)
            return string.format("#%02x%02x%02x", gray, gray, gray)
        end
    end

    local function get_hl_group(code)
        if hl_cache[code] then
            return hl_cache[code]
        end
        local hex = code_to_hex(code)
        if not hex then
            return nil
        end

        local r = tonumber(hex:sub(2, 3), 16)
        local g = tonumber(hex:sub(4, 5), 16)
        local b = tonumber(hex:sub(6, 7), 16)
        local luminance = 0.299 * r + 0.587 * g + 0.114 * b
        local fg = luminance > 135 and "#000000" or "#ffffff"

        local name = "Color256_" .. code
        vim.api.nvim_set_hl(0, name, { bg = hex, fg = fg })
        hl_cache[code] = name
        return name
    end

    local function highlight_buffer(bufnr)
        bufnr = bufnr or vim.api.nvim_get_current_buf()
        if not vim.api.nvim_buf_is_valid(bufnr) then
            return
        end

        vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
        local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

        for line_idx, line in ipairs(lines) do
            local search_from = 1
            while true do
                local s, e, num_str = line:find("color(%d+)", search_from)
                if not s then
                    break
                end

                local prev_ok = (s == 1) or not line:sub(s - 1, s - 1):match("[%w_]")
                local next_ok = (e == #line) or not line:sub(e + 1, e + 1):match("[%w_]")
                local code = tonumber(num_str)

                if prev_ok and next_ok and code and code >= 0 and code <= 255 then
                    local hl_group = get_hl_group(code)
                    if hl_group then
                        vim.api.nvim_buf_set_extmark(bufnr, ns, line_idx - 1, s - 1, {
                            end_col = e,
                            hl_group = hl_group,
                        })
                    end
                end

                search_from = e + 1
            end
        end
    end

    local group = vim.api.nvim_create_augroup("Color256Extmarks", { clear = true })
    vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedI", "InsertLeave" }, {
        group = group,
        callback = function(args)
            highlight_buffer(args.buf)
        end,
    })

    highlight_buffer(vim.api.nvim_get_current_buf())

    local name_ns = vim.api.nvim_create_namespace("named_colors_extmarks")
    local name_hl_cache = {}

    local named_colors = {
  black = "#000000",
  red = "#cd3131",
  green = "#0dbc79",
  yellow = "#e5e510",
  blue = "#2472c8",
  magenta = "#bc3fbc",
  cyan = "#11a8cd",
  white = "#e5e5e5",
  brightblack = "#666666",
  brightred = "#f14c4c",
  brightgreen = "#23d18b",
  brightyellow = "#f5f543",
  brightblue = "#3b8eea",
  brightmagenta = "#d670d6",
  brightcyan = "#29b8db",
  brightwhite = "#ffffff",
}

    local function get_named_hl_group(name, hex)
        if name_hl_cache[name] then
            return name_hl_cache[name]
        end

        local r = tonumber(hex:sub(2, 3), 16)
        local g = tonumber(hex:sub(4, 5), 16)
        local b = tonumber(hex:sub(6, 7), 16)
        local luminance = 0.299 * r + 0.587 * g + 0.114 * b
        local fg = luminance > 135 and "#000000" or "#ffffff"

        local group_name = "NamedColor_" .. name
        vim.api.nvim_set_hl(0, group_name, { bg = hex, fg = fg })
        name_hl_cache[name] = group_name
        return group_name
    end

    local function highlight_named_colors(bufnr)
        bufnr = bufnr or vim.api.nvim_get_current_buf()
        if not vim.api.nvim_buf_is_valid(bufnr) then
            return
        end

        vim.api.nvim_buf_clear_namespace(bufnr, name_ns, 0, -1)
        local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

        for line_idx, line in ipairs(lines) do
            local search_from = 1
            while true do
                local s, e, word = line:find("([%a]+)", search_from)
                if not s then
                    break
                end

                local prev_ok = (s == 1) or not line:sub(s - 1, s - 1):match("[%w_-]")
                local next_ok = (e == #line) or not line:sub(e + 1, e + 1):match("[%w_-]")
                local lower = word:lower()
                local hex = prev_ok and next_ok and named_colors[lower]

                if hex then
                    vim.api.nvim_buf_set_extmark(bufnr, name_ns, line_idx - 1, s - 1, {
                        end_col = e,
                        hl_group = get_named_hl_group(lower, hex),
                    })
                end

                search_from = e + 1
            end
        end
    end

    vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedI", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("NamedColorsExtmarks", { clear = true }),
        callback = function(args)
            highlight_named_colors(args.buf)
        end,
    })

    highlight_named_colors(vim.api.nvim_get_current_buf())
