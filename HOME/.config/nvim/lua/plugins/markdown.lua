-- ───────────────────────╮
-- MARKDOWN CONFIGURATION │
-- ───────────────────────┴─────────────────────────────────────────────────────
-- Table of Contents

-- 1.0.COLORS
-- 1.1.COLORS-FOR-HEADINGS

-- color of the icon in the number column
vim.api.nvim_set_hl(0, 'RenderMarkdownH1', { fg = '#BF616A' })
vim.api.nvim_set_hl(0, 'RenderMarkdownH2', { fg = '#eccb8b' })
vim.api.nvim_set_hl(0, 'RenderMarkdownH3', { fg = '#a3be8c' })
vim.api.nvim_set_hl(0, 'RenderMarkdownH4', { fg = '#88c0d0' })
vim.api.nvim_set_hl(0, 'RenderMarkdownH5', { fg = '#81a1c1' })
vim.api.nvim_set_hl(0, 'RenderMarkdownH6', { fg = '#b48ead' })

-- color of the header 
vim.api.nvim_set_hl(0, 'RenderMarkdownH1Bg', { fg = '#BF616A', bg = nil, bold = false, italic = false })
vim.api.nvim_set_hl(0, 'RenderMarkdownH2Bg', { fg = '#eccb8b', bg = nil })
vim.api.nvim_set_hl(0, 'RenderMarkdownH3Bg', { fg = '#a3be8c', bg = nil })
vim.api.nvim_set_hl(0, 'RenderMarkdownH4Bg', { fg = '#88c0d0', bg = nil })
vim.api.nvim_set_hl(0, 'RenderMarkdownH5Bg', { fg = '#81a1c1', bg = nil })
vim.api.nvim_set_hl(0, 'RenderMarkdownH6Bg', { fg = '#b48ead', bg = nil })


-- ─────────────────────────────────────────────────────────────────────────────
-- 1.2.COLORS-FOR-CODE-BLOCKS

vim.api.nvim_set_hl(0, 'RenderMarkdownCode', { bg = nil })
-- vim.api.nvim_set_hl(0, 'RenderMarkdownCodeInfo', { bg = nil })
-- vim.api.nvim_set_hl(0, 'RenderMarkdownCodeBorder', { bg = nil })
-- vim.api.nvim_set_hl(0, 'RenderMarkdownCodeFallback', { bg = nil })
-- vim.api.nvim_set_hl(0, 'RenderMarkdownCodeInline', { bg = nil })


-- ─────────────────────────────────────────────────────────────────────────────
-- 1.3.COLORS-FOR-BULLETS

vim.api.nvim_set_hl(0, 'RenderMarkdownBullet', { fg = '#fd9d62' })


-- ─────────────────────────────────────────────────────────────────────────────
-- 1.4.COLORS-FOR-CHECKBOXES

vim.api.nvim_set_hl(0, 'RenderMarkdownUnchecked', { fg = '#ff5050' })
vim.api.nvim_set_hl(0, 'RenderMarkdownChecked', { fg = '#A6e22e' })

-- ─────────────────────────────────────────────────────────────────────────────
-- 1.5.COLORS-FOR-BLOCKQUOTES

vim.api.nvim_set_hl(0, 'RenderMarkdownQuote1', { fg = '#fdb082' })
vim.api.nvim_set_hl(0, 'RenderMarkdownQuote2', { fg = '#97d8ea' })
vim.api.nvim_set_hl(0, 'RenderMarkdownQuote3', { fg = '#fdb082' })
vim.api.nvim_set_hl(0, 'RenderMarkdownQuote4', { fg = '#97d8ea' })
vim.api.nvim_set_hl(0, 'RenderMarkdownQuote5', { fg = '#fdb082' })
vim.api.nvim_set_hl(0, 'RenderMarkdownQuote6', { fg = '#97d8ea' })


-- ─────────────────────────────────────────────────────────────────────────────
-- 1.6.COLORS-FOR-TABLES

vim.api.nvim_set_hl(0, 'RenderMarkdownTableHead', { fg = '#fdb082' })
vim.api.nvim_set_hl(0, 'RenderMarkdownTableRow', { fg = '#97d8ea' })


-- ─────────────────────────────────────────────────────────────────────────────
    require('render-markdown').setup({
-- ─────────────────────────────────────────────────────────────────────────────

-- 2.HEADINGS

        heading = {

            -- Useful context to have when evaluating values.
            -- | level    | the number of '#' in the heading marker         |
            -- | sections | for each level how deeply nested the heading is |
    
            -- Turn on / off heading icon & background rendering.
            enabled = true,

            -- Additional modes to render headings.
            render_modes = false,

            -- Turn on / off atx heading rendering.
            atx = true,

            -- Turn on / off setext heading rendering.
            setext = true,

            -- Turn on / off sign column related rendering.
            sign = false,

            -- Replaces '#+' of 'atx_h._marker'.
            -- Output is evaluated depending on the type.
            -- | function | `value(context)`              |
            -- | string[] | `cycle(value, context.level)` |
            icons = { " ", " ", " ", " ", " ", " " },

            -- Determines how icons fill the available space.
            -- | eol     | '#'s are concealed and icon is placed at right most column   |
            -- | right   | '#'s are concealed and icon is appended to right side        |
            -- | inline  | '#'s are concealed and icon is inlined on left side          |
            -- | overlay | icon is left padded with spaces and overlayed hiding all '#' |
            position = 'inline',

            -- Added to the sign column if enabled.
            -- Output is evaluated by `cycle(value, context.level)`.
            signs = { '󰫎 ' },

            -- Width of the heading background.
            -- | block | width of the heading text |
            -- | full  | full width of the window  |
            -- Can also be a list of the above values evaluated by `clamp(value, context.level)`.
            width = 'full',

            -- Amount of margin to add to the left of headings.
            -- Margin available space is computed after accounting for padding.
            -- If a float < 1 is provided it is treated as a percentage of available window space.
            -- Can also be a list of numbers evaluated by `clamp(value, context.level)`.
            left_margin = 0,

            -- Amount of padding to add to the left of headings.
            -- Output is evaluated using the same logic as 'left_margin'.
            left_pad = 0,

            -- Amount of padding to add to the right of headings when width is 'block'.
            -- Output is evaluated using the same logic as 'left_margin'.
            right_pad = 0,

            -- Minimum width to use for headings when width is 'block'.
            -- Can also be a list of integers evaluated by `clamp(value, context.level)`.
            min_width = 0,

            -- Determines if a border is added above and below headings.
            -- Can also be a list of booleans evaluated by `clamp(value, context.level)`.
            border = false,

            -- Always use virtual lines for heading borders instead of attempting to use empty lines.
            border_virtual = false,

            -- Highlight the start of the border using the foreground highlight.
            border_prefix = false,

            -- Used above heading for border.
            above = '▄',

            -- Used below heading for border.
            below = '▀',

            -- Highlight for the heading icon and extends through the entire line.
            -- Output is evaluated by `clamp(value, context.level)`.
            backgrounds = {
                'RenderMarkdownH1Bg',
                'RenderMarkdownH2Bg',
                'RenderMarkdownH3Bg',
                'RenderMarkdownH4Bg',
                'RenderMarkdownH5Bg',
                'RenderMarkdownH6Bg',
            },

            -- Highlight for the heading and sign icons.
            -- Output is evaluated using the same logic as 'backgrounds'.
            foregrounds = {
                'RenderMarkdownH1',
                'RenderMarkdownH2',
                'RenderMarkdownH3',
                'RenderMarkdownH4',
                'RenderMarkdownH5',
                'RenderMarkdownH6',
            },

            -- Define custom heading patterns which allow you to override various properties based on
            -- the contents of a heading.
            -- The key is for healthcheck and to allow users to change its values, value type below.
            -- | pattern    | matched against the heading text @see :h lua-patterns |
            -- | icon       | optional override for the icon                        |
            -- | background | optional override for the background                  |
            -- | foreground | optional override for the foreground                  |
            custom = {},
        },


-- ─────────────────────────────────────────────────────────────────────────────
-- 3.PARAGRAPHS

        paragraph = {

            -- Useful context to have when evaluating values.
            -- | text | text value of the node |
    
            -- Turn on / off paragraph rendering.
            enabled = true,

            -- Additional modes to render paragraphs.
            render_modes = false,

            -- Amount of margin to add to the left of paragraphs.
            -- If a float < 1 is provided it is treated as a percentage of available window space.
            -- Output is evaluated depending on the type.
            -- | function | `value(context)` |
            -- | number   | `value`          |
            left_margin = 0,

            -- Amount of padding to add to the first line of each paragraph.
            -- Output is evaluated using the same logic as 'left_margin'.
            indent = 0,

            -- Minimum width to use for paragraphs.
            min_width = 0,
        },


-- ─────────────────────────────────────────────────────────────────────────────
-- 4.CODE-BLOCKS


    code = {
        enabled = true,
        render_modes = false,
        sign = false,
        conceal_delimiters = true,
        language = true,
        position = 'left',
        language_icon = true,
        language_name = true,
        language_info = true,
        language_pad = 0,
        disable = {},
        disable_background = { 'diff' },
        background_inset = 1,
        width = 'block',
        left_margin = 0,
        left_pad = 2,
        right_pad = 0,
        min_width = 0,
        border = 'hide',
        language_border = '█',
        language_left = '',
        language_right = '',
        above = '▄',
        below = '▀',
        inline = true,
        inline_left = '',
        inline_right = '',
        inline_pad = 0,
        priority = 140,
        highlight = 'RenderMarkdownCode',
        highlight_info = 'RenderMarkdownCodeInfo',
        highlight_language = nil,
        highlight_border = 'RenderMarkdownCodeBorder',
        highlight_fallback = 'RenderMarkdownCodeFallback',
        highlight_inline = 'RenderMarkdownCodeInline',
        highlight_inline_left = nil,
        highlight_inline_right = nil,
        style = 'full',
    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 5.DASHED-LINE

    dash = {
        -- Useful context to have when evaluating values.
        -- | width | width of the current window |

        -- Turn on / off thematic break rendering.
        enabled = true,

        -- Additional modes to render dash.
        render_modes = false,

        -- Replaces '---'|'***'|'___'|'* * *' of 'thematic_break'.
        -- The icon gets repeated across the window's width.
        icon = '─',

        -- Width of the generated line.
        -- If a float < 1 is provided it is treated as a percentage of available window space.
        -- Output is evaluated depending on the type.
        -- | function | `value(context)`    |
        -- | number   | `value`             |
        -- | full     | width of the window |
        width = 30,

        -- Amount of margin to add to the left of dash.
        -- If a float < 1 is provided it is treated as a percentage of available window space.
        left_margin = 0,

        -- Priority to assign to dash.
        priority = nil,

        -- Highlight for the whole line generated from the icon.
        highlight = 'RenderMarkdownDash',

    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 6.LIST-BULLETS

    bullet = {
        -- Useful context to have when evaluating values.
        -- | level | how deeply nested the list is, 1-indexed          |
        -- | index | how far down the item is at that level, 1-indexed |
        -- | value | text value of the marker node                     |

        -- Turn on / off list bullet rendering
        enabled = true,

        -- Additional modes to render list bullets
        render_modes = false,

        -- Replaces '-'|'+'|'*' of 'list_item'.
        -- If the item is a 'checkbox' a conceal is used to hide the bullet instead.
        -- Output is evaluated depending on the type.
        -- | function   | `value(context)`                                    |
        -- | string     | `value`                                             |
        -- | string[]   | `cycle(value, context.level)`                       |
        -- | string[][] | `clamp(cycle(value, context.level), context.index)` |
        icons = { '●', '○', '◆', '◇' },

        -- Replaces 'n.'|'n)' of 'list_item'.
        -- Output is evaluated using the same logic as 'icons'.
        ordered_icons = function(ctx)
            local value = vim.trim(ctx.value)
            local index = tonumber(value:sub(1, #value - 1)) or 0
            return ('%d.'):format(index > 1 and index or ctx.index)
        end,

        -- Padding to add to the left of bullet point.
        -- Output is evaluated depending on the type.
        -- | function | `value(context)` |
        -- | integer  | `value`          |
        left_pad = 0,

        -- Padding to add to the right of bullet point.
        -- Output is evaluated using the same logic as 'left_pad'.
        right_pad = 0,

        -- Highlight for the bullet icon.
        -- Output is evaluated using the same logic as 'icons'.
        highlight = 'RenderMarkdownBullet',

        -- Highlight for item associated with the bullet point.
        -- Output is evaluated using the same logic as 'icons'.
        scope_highlight = {},

        -- Priority to assign to scope highlight.
        scope_priority = nil,

    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 7.CHECKBOXES

    checkbox = {
        -- Checkboxes are a special instance of a 'list_item' that start with a 'shortcut_link'.
        -- There are two special states for unchecked & checked defined in the markdown grammar.

        -- Turn on / off checkbox state rendering.
        enabled = true,

        -- Additional modes to render checkboxes.
        render_modes = false,

        -- Render the bullet point before the checkbox.
        bullet = false,

        -- Padding to add to the left of checkboxes.
        left_pad = 0,

        -- Padding to add to the right of checkboxes.
        right_pad = 0,

        unchecked = {
            -- Replaces '[ ]' of 'task_list_marker_unchecked'.
            icon = ' ',

            -- Highlight for the unchecked icon.
            highlight = 'RenderMarkdownUnchecked',

            -- Highlight for item associated with unchecked checkbox.
            scope_highlight = nil,
        },

        checked = {
            -- Replaces '[x]' of 'task_list_marker_checked'.
            icon = ' ',

            -- Highlight for the checked icon.
            highlight = 'RenderMarkdownChecked',

            -- Highlight for item associated with checked checkbox.
            scope_highlight = nil,
        },

        -- Define custom checkbox states, more involved, not part of the markdown grammar.
        -- As a result this requires neovim >= 0.10.0 since it relies on 'inline' extmarks.
        -- The key is for healthcheck and to allow users to change its values, value type below.
        -- | raw             | matched against the raw text of a 'shortcut_link'           |
        -- | rendered        | replaces the 'raw' value when rendering                     |
        -- | highlight       | highlight for the 'rendered' icon                           |
        -- | scope_highlight | optional highlight for item associated with custom checkbox |
        -- stylua: ignore
        custom = {},

        -- Priority to assign to scope highlight.
        scope_priority = nil,

    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 8.BLOCK QUOTES

    quote = {
        -- Turn on / off block quote & callout rendering.
        enabled = true,

        -- Additional modes to render quotes.
        render_modes = false,

        -- Replaces '>' of 'block_quote'.
        icon = '▋',

        -- Whether to repeat icon on wrapped lines. Requires neovim >= 0.10. This will obscure text
        -- if incorrectly configured with :h 'showbreak', :h 'breakindent' and :h 'breakindentopt'.
        -- A combination of these that is likely to work follows.
        -- | showbreak      | '  ' (2 spaces)   |
        -- | breakindent    | true              |
        -- | breakindentopt | '' (empty string) |
        -- These are not validated by this plugin. If you want to avoid adding these to your main
        -- configuration then set them in win_options for this plugin.
        repeat_linebreak = false,

        -- Highlight for the quote icon.
        -- If a list is provided output is evaluated by `cycle(value, level)`.
        highlight = {
            'RenderMarkdownQuote1',
            'RenderMarkdownQuote2',
            'RenderMarkdownQuote3',
            'RenderMarkdownQuote4',
            'RenderMarkdownQuote5',
            'RenderMarkdownQuote6',
        },

    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 9.TABLES

    pipe_table = {
        -- Turn on / off pipe table rendering.
        enabled = true,

        -- Additional modes to render pipe tables.
        render_modes = false,

        -- Pre configured settings largely for setting table border easier.
        -- | heavy  | use thicker border characters     |
        -- | double | use double line border characters |
        -- | round  | use round border corners          |
        -- | none   | does nothing                      |
        preset = 'none',

        -- Determines how individual cells of a table are rendered.
        -- | overlay | writes completely over the table, removing conceal behavior and highlights |
        -- | raw     | replaces only the '|' characters in each row, leaving the cells unmodified |
        -- | padded  | raw + cells are padded to maximum visual width for each column             |
        -- | trimmed | padded except empty space is subtracted from visual width calculation      |
        cell = 'padded',

        -- Fit wide tables to the current window by wrapping individual cells.
        wrap = true,

        -- Draw a horizontal line between every body row.
        grid = false,

        -- Adjust the computed width of table cells using custom logic.
        cell_offset = function()
            return 0
        end,
        -- Amount of space to put between cell contents and border.
        padding = 1,

        -- Minimum column width to use for padded or trimmed cell.
        min_width = 0,

        -- Characters used to replace table border.
        -- Correspond to top(3), delimiter(3), bottom(3), vertical, & horizontal.
        -- stylua: ignore
        border = {
            '╓', '╥', '╖',
            '╟', '╫', '╢',
            '╙', '╨', '╜',
            '║', '─'
        },

        -- Turn on / off top & bottom lines.
        border_enabled = true,

        -- Priority to assign to table border.
        border_priority = nil,

        -- Always use virtual lines for table borders instead of attempting to use empty lines.
        -- Will be automatically enabled if indentation module is enabled.
        border_virtual = false,

        -- Gets placed in delimiter row for each column, position is based on alignment.
        alignment_indicator = '┅',

        -- Highlight for table heading, delimiter, and the line above.
        head = 'RenderMarkdownTableHead',

        -- Highlight for everything else, main table rows and the line below.
        row = 'RenderMarkdownTableRow',

        -- Determines how the table as a whole is rendered.
        -- | none   | { enabled = false }        |
        -- | normal | { border_enabled = false } |
        -- | full   | uses all default values    |
        style = 'full',

    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 10.CALLOUTS

    callout = {
        -- Callouts are a special instance of a 'block_quote' that start with a 'shortcut_link'.
        -- The key is for healthcheck and to allow users to change its values, value type below.
        -- | raw        | matched against the raw text of a 'shortcut_link', case insensitive |
        -- | rendered   | replaces the 'raw' value when rendering                             |
        -- | highlight  | highlight for the 'rendered' text and quote markers                 |
        -- | quote_icon | optional override for quote.icon value for individual callout       |
        -- | category   | optional metadata useful for filtering                              |

        note      = { raw = '[!NOTE]',      rendered = '󰋽 Note',      highlight = 'RenderMarkdownInfo',    category = 'github'   },
        tip       = { raw = '[!TIP]',       rendered = '󰌶 Tip',       highlight = 'RenderMarkdownSuccess', category = 'github'   },
        important = { raw = '[!IMPORTANT]', rendered = '󰅾 Important', highlight = 'RenderMarkdownHint',    category = 'github'   },
        warning   = { raw = '[!WARNING]',   rendered = '󰀪 Warning',   highlight = 'RenderMarkdownWarn',    category = 'github'   },
        caution   = { raw = '[!CAUTION]',   rendered = '󰳦 Caution',   highlight = 'RenderMarkdownError',   category = 'github'   },
        -- Obsidian: https://help.obsidian.md/Editing+and+formatting/Callouts
        abstract  = { raw = '[!ABSTRACT]',  rendered = '󰨸 Abstract',  highlight = 'RenderMarkdownInfo',    category = 'obsidian' },
        summary   = { raw = '[!SUMMARY]',   rendered = '󰨸 Summary',   highlight = 'RenderMarkdownInfo',    category = 'obsidian' },
        tldr      = { raw = '[!TLDR]',      rendered = '󰨸 Tldr',      highlight = 'RenderMarkdownInfo',    category = 'obsidian' },
        info      = { raw = '[!INFO]',      rendered = '󰋽 Info',      highlight = 'RenderMarkdownInfo',    category = 'obsidian' },
        todo      = { raw = '[!TODO]',      rendered = '󰗡 Todo',      highlight = 'RenderMarkdownInfo',    category = 'obsidian' },
        hint      = { raw = '[!HINT]',      rendered = '󰌶 Hint',      highlight = 'RenderMarkdownSuccess', category = 'obsidian' },
        success   = { raw = '[!SUCCESS]',   rendered = '󰄬 Success',   highlight = 'RenderMarkdownSuccess', category = 'obsidian' },
        check     = { raw = '[!CHECK]',     rendered = '󰄬 Check',     highlight = 'RenderMarkdownSuccess', category = 'obsidian' },
        done      = { raw = '[!DONE]',      rendered = '󰄬 Done',      highlight = 'RenderMarkdownSuccess', category = 'obsidian' },
        question  = { raw = '[!QUESTION]',  rendered = '󰘥 Question',  highlight = 'RenderMarkdownWarn',    category = 'obsidian' },
        help      = { raw = '[!HELP]',      rendered = '󰘥 Help',      highlight = 'RenderMarkdownWarn',    category = 'obsidian' },
        faq       = { raw = '[!FAQ]',       rendered = '󰘥 Faq',       highlight = 'RenderMarkdownWarn',    category = 'obsidian' },
        attention = { raw = '[!ATTENTION]', rendered = '󰀪 Attention', highlight = 'RenderMarkdownWarn',    category = 'obsidian' },
        failure   = { raw = '[!FAILURE]',   rendered = '󰅖 Failure',   highlight = 'RenderMarkdownError',   category = 'obsidian' },
        fail      = { raw = '[!FAIL]',      rendered = '󰅖 Fail',      highlight = 'RenderMarkdownError',   category = 'obsidian' },
        missing   = { raw = '[!MISSING]',   rendered = '󰅖 Missing',   highlight = 'RenderMarkdownError',   category = 'obsidian' },
        danger    = { raw = '[!DANGER]',    rendered = '󱐌 Danger',    highlight = 'RenderMarkdownError',   category = 'obsidian' },
        error     = { raw = '[!ERROR]',     rendered = '󱐌 Error',     highlight = 'RenderMarkdownError',   category = 'obsidian' },
        bug       = { raw = '[!BUG]',       rendered = '󰨰 Bug',       highlight = 'RenderMarkdownError',   category = 'obsidian' },
        example   = { raw = '[!EXAMPLE]',   rendered = '󰉹 Example',   highlight = 'RenderMarkdownHint' ,   category = 'obsidian' },
        quote     = { raw = '[!QUOTE]',     rendered = '󱆨 Quote',     highlight = 'RenderMarkdownQuote',   category = 'obsidian' },
        cite      = { raw = '[!CITE]',      rendered = '󱆨 Cite',      highlight = 'RenderMarkdownQuote',   category = 'obsidian' },
    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 11.LINKS

    link = {
        -- Turn on / off inline link icon rendering.
        enabled = true,

        -- Additional modes to render links.
        render_modes = false,

        -- How to handle footnote links, start with a '^'.
        footnote = {

            -- Turn on / off footnote rendering.
            enabled = true,

            -- Inlined with content.
            icon = '󰯔 ',

            -- Custom processing for footnote body to show.
            -- Runs before prefix / suffix are added and superscript processing.
            body = function(ctx)
                return ctx.text
            end,

            -- Replace value with superscript equivalent.
            superscript = true,

            -- Added before link content.
            prefix = '',

            -- Added after link content.
            suffix = '',
        },

        -- Inlined with 'image' elements.
        image = '󰥶 ',

        -- Check custom for 'image' elements.
        image_custom = true,

        -- Inlined with 'email_autolink' elements.
        email = '󰀓 ',

        -- Fallback icon for 'inline_link' and 'uri_autolink' elements.
        hyperlink = '󰌹 ',

        -- Applies to the inlined icon as a fallback.
        highlight = 'RenderMarkdownLink',

        -- Applies to the link title.
        highlight_title = 'RenderMarkdownLinkTitle',

        -- Applies to WikiLink elements.
        wiki = {
            -- Turn on / off WikiLink rendering.
            enabled = true,

            -- Inlined with content.
            icon = '󱗖 ',

            -- Hide destination if there is an alias.
            conceal_destination = true,

            -- Custom processing for WikiLink body to show.
            body = function()
                return nil
            end,

            -- Applies to the inlined icon.
            highlight = 'RenderMarkdownWikiLink',

            -- Highlight for item associated with the WikiLink.
            scope_highlight = nil,
        },

        -- Define custom destination patterns so icons can quickly inform you of what a link
        -- contains. Applies to 'image', 'inline_link', 'uri_autolink', and WikiLink nodes.
        -- When multiple patterns match a link the one with the longer pattern is used.
        -- The key is for healthcheck and to allow users to change its values, value type below.
        -- | icon      | gets inlined before the link text                               |
        -- | pattern   | matched against the destination text                            |
        -- | kind      | optional determines how pattern is checked                      |
        -- |           | pattern | @see :h lua-patterns, is the default if not set       |
        -- |           | prefix  | @see :h vim.startswith()                              |
        -- |           | suffix  | @see :h vim.endswith()                                |
        -- |           | url     | similar to pattern with additional prefix checks      |
        -- | priority  | optional used when multiple match, uses pattern length if empty |
        -- | highlight | optional highlight for 'icon', uses fallback highlight if empty |
        -- stylua: ignore
        custom = {
            web = { icon = '󰖟 ', pattern = '^http' },
            apple = { icon = ' ', pattern = 'apple%.com', kind = 'url' },
            discord = { icon = '󰙯 ', pattern = 'discord%.com', kind = 'url' },
            github = { icon = '󰊤 ', pattern = 'github%.com', kind = 'url' },
            gitlab = { icon = '󰮠 ', pattern = 'gitlab%.com', kind = 'url' },
            google = { icon = '󰊭 ', pattern = 'google%.com', kind = 'url' },
            hackernews = { icon = ' ', pattern = 'ycombinator%.com', kind = 'url' },
            linkedin = { icon = '󰌻 ', pattern = 'linkedin%.com', kind = 'url' },
            microsoft = { icon = ' ', pattern = 'microsoft%.com', kind = 'url' },
            neovim = { icon = ' ', pattern = 'neovim%.io', kind = 'url' },
            reddit = { icon = '󰑍 ', pattern = 'reddit%.com', kind = 'url' },
            slack = { icon = '󰒱 ', pattern = 'slack%.com', kind = 'url' },
            stackoverflow = { icon = '󰓌 ', pattern = 'stackoverflow%.com', kind = 'url' },
            steam = { icon = ' ', pattern = 'steampowered%.com', kind = 'url' },
            twitter = { icon = ' ', pattern = 'twitter%.com', kind = 'url' },
            wikipedia = { icon = '󰖬 ', pattern = 'wikipedia%.org', kind = 'url' },
            x = { icon = ' ', pattern = 'x%.com', kind = 'url' },
            youtube = { icon = '󰗃 ', pattern = 'youtube[^.]*%.com', kind = 'url' },
            youtube_short = { icon = '󰗃 ', pattern = 'youtu%.be', kind = 'url' },
        },
    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 12.SIGNS

    sign = {
        -- Turn on / off sign rendering.
        enabled = false,

        -- Priority to assign to sign.
        priority = nil,

        -- Applies to background of sign text.
        highlight = 'RenderMarkdownSign',
    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 13.INDENT

    indent = {
        -- Mimic org-indent-mode behavior by indenting everything under a heading based on the
        -- level of the heading. Indenting starts from level 2 headings onward by default.

        -- Turn on / off org-indent-mode.
        enabled = false,

        -- Additional modes to render indents.
        render_modes = false,

        -- Amount of additional padding added for each heading level.
        per_level = 2,

        -- Heading levels <= this value will not be indented.
        -- Use 0 to begin indenting from the very first level.
        skip_level = 1,

        -- Do not indent heading titles, only the body.
        skip_heading = false,

        -- Prefix added when indenting, one per level.
        icon = '▎',

        -- Priority to assign to extmarks.
        priority = 0,

        -- Applied to icon.
        highlight = 'RenderMarkdownIndent',
    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 14.LATEX

    latex = {
        enabled = true,
        render_modes = false,
        converter = { 'utftex', 'latex2text' },
        inline = true,
        block = true,
        highlight = 'RenderMarkdownMath',
        position = 'center',
        top_pad = 0,
        bottom_pad = 0,
    },


-- ─────────────────────────────────────────────────────────────────────────────
-- 15.OTHER-OPTIONS

    completions = { 
        lsp = { 
            enabled = true, 
        },
    },


    render_modes = {
        'n',
        'v',
        'V',
        '\22',
        'i',
        't',
    },

    anti_conceal = {
        enabled = true,
        disabled_modes = false,
        above = 0,
        below = 0,
        -- Which elements to always show, ignoring anti conceal behavior. Values can either be
        -- booleans to fix the behavior or string lists representing modes where anti conceal
        -- behavior will be ignored. Valid values are:
        --   bullet
        --   callout
        --   check_icon, check_scope
        --   code_background, code_border, code_language
        --   dash
        --   head_background, head_border, head_icon
        --   indent
        --   link
        --   quote
        --   sign
        --   table_border
        --   virtual_lines
        ignore = {
            code_background = true,
            indent = true,
            sign = true,
            virtual_lines = true,
        },
    },

    preset = 'none',

    enabled = true, 

        injections = {
        gitcommit = {
            enabled = true,
            query = [[
                ((message) @injection.content
                    (#set! injection.combined)
                    (#set! injection.include-children)
                    (#set! injection.language "markdown"))
            ]],
        },
    },

        markdown = {
        disable = true,
        directives = {
            { id = 17, name = 'conceal_lines' },
            { id = 18, name = 'conceal_lines' },
        },
    },

        on = {
        attach = function() end,
        initial = function() end,
        render = function() end,
        clear = function() end,
    },

        max_file_size = 10.0,

        debounce = 100,

            win_options = {
        conceallevel = { default = vim.o.conceallevel, rendered = 3 },
        concealcursor = { default = vim.o.concealcursor, rendered = '' },
    },

        overrides = {
        buflisted = {},
        buftype = {
            nofile = {
                render_modes = true,
                padding = { highlight = 'NormalFloat' },
                sign = { enabled = false },
            },
        },
        filetype = {},
    },

        overrides = {
        buftype = {
            nofile = {
                code = { left_pad = 0, right_pad = 0 },
            },
        },
    },

        log_level = 'error',
    log_runtime = false,

        padding = {
        highlight = 'Normal',
    },


    file_types = { 
        'markdown',
        'wiki'
    },

    })




