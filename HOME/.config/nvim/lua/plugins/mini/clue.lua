local miniclue = require("mini.clue")

local vimwiki_clues = {
	-- Group labels
	{ mode = "n", keys = "<Leader>w", desc = "+Wiki" },
	{ mode = "n", keys = "<Leader>w<Leader>", desc = "+Diary" },

	-- Global Wiki mappings
	{ mode = "n", keys = "<Leader>ww", desc = "Open default wiki index" },
	{ mode = "n", keys = "<Leader>ws", desc = "Select and open wiki index" },

	-- Global Diary mappings
	{ mode = "n", keys = "<Leader>w<Leader>i", desc = "Update diary index links" },
	{ mode = "n", keys = "<Leader>w<Leader>w", desc = "Open default wiki diary index" },
	{ mode = "n", keys = "<Leader>w<Leader>t", desc = "Open today's diary note" },
	{ mode = "n", keys = "<Leader>w<Leader>y", desc = "Open yesterday's diary note" },
	{ mode = "n", keys = "<Leader>w<Leader>m", desc = "Open tomorrow's diary note" },

	-- Buffer-local Wiki mappings
	{ mode = "n", keys = "<Leader>wh", desc = "Convert current page to HTML" },
	{ mode = "n", keys = "<Leader>whh", desc = "Convert to HTML and open in browser" },
	{ mode = "n", keys = "<Leader>wn", desc = "Goto or create wiki page" },
	{ mode = "n", keys = "<Leader>wd", desc = "Delete current wiki page" },
	{ mode = "n", keys = "<Leader>wr", desc = "Rename current wiki page" },
	{ mode = { "n", "x" }, keys = "<Leader>wc", desc = "Colorize text/selection" },

	-- Lists, tasks, and tables (`g` prefix)
	{ mode = "n", keys = "gnt", desc = "Jump to next incomplete task" },
	{ mode = { "n", "x" }, keys = "gl", desc = "Remove checkbox on current line" },
	{ mode = { "n", "x" }, keys = "glx", desc = "Toggle rejected list item" },
	{ mode = { "n", "x" }, keys = "gln", desc = "Increment list item checkbox" },
	{ mode = { "n", "x" }, keys = "glp", desc = "Decrement list item checkbox" },
	{ mode = "n", keys = "glh", desc = "Decrease list item level" },
	{ mode = "n", keys = "gll", desc = "Increase list item level" },
	{ mode = "n", keys = "glr", desc = "Renumber current list" },
	{ mode = "n", keys = "gL", desc = "Remove checkboxes in list" },
	{ mode = "n", keys = "gLh", desc = "Decrease list item & children level" },
	{ mode = "n", keys = "gLH", desc = "Decrease list item & children level" },
	{ mode = "n", keys = "gLl", desc = "Increase list item & children level" },
	{ mode = "n", keys = "gLL", desc = "Increase list item & children level" },
	{ mode = "n", keys = "gLr", desc = "Renumber all lists in buffer" },
	{ mode = "n", keys = "gLR", desc = "Renumber all lists in buffer" },
	{ mode = "n", keys = "gqq", desc = "Align table (auto-fit)" },
	{ mode = "n", keys = "gq1", desc = "Align table column 1 (auto-fit)" },
	{ mode = "n", keys = "gww", desc = "Align table (wrap)" },
	{ mode = "n", keys = "gw1", desc = "Align table column 1 (wrap)" },

	-- Header navigation (`[` and `]` prefixes)
	{ mode = "n", keys = "]u", desc = "Go to parent header" },
	{ mode = "n", keys = "[u", desc = "Go to parent header" },
	{ mode = "n", keys = "]]", desc = "Go to next header" },
	{ mode = "n", keys = "[[", desc = "Go to previous header" },
	{ mode = "n", keys = "]=", desc = "Go to next sibling header" },
	{ mode = "n", keys = "[=", desc = "Go to previous sibling header" },
}

miniclue.setup({
	triggers = {
		-- Leader triggers
		{ mode = { "n", "x" }, keys = "<Leader>" },

		-- `[` and `]` keys
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },

		-- Built-in completion
		{ mode = "i", keys = "<C-x>" },

		-- `g` key
		{ mode = { "n", "x" }, keys = "g" },

		-- Marks
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },

		-- Registers
		{ mode = { "n", "x" }, keys = '"' },
		{ mode = { "i", "c" }, keys = "<C-r>" },

		-- Window commands
		{ mode = "n", keys = "<C-w>" },

		-- `z` key
		{ mode = { "n", "x" }, keys = "z" },
	},

	clues = {
		{ mode = "n", keys = "<Leader>0", desc = "+File_Layout" },
		{ mode = "n", keys = "<Leader>f", desc = "+Find" },
		{ mode = "n", keys = "<Leader>e", desc = "+Edit" },
		vimwiki_clues,

		-- Enhance this by adding descriptions for <Leader> mapping groups
		miniclue.gen_clues.square_brackets(),
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},

	-- Clue window settings
	window = {
		-- Floating window config
		config = {},
		-- Delay before showing clue window
		delay = 0,
		-- Keys to scroll inside the clue window
		scroll_down = "<C-down>",
		scroll_up = "<C-up>",
	},
})


-- local miniclue = require("mini.clue")
-- miniclue.setup({
-- 	triggers = {
-- 		-- Leader triggers
-- 		{ mode = { "n", "x" }, keys = "<Leader>" },
--
-- 		-- `[` and `]` keys
-- 		{ mode = "n", keys = "[" },
-- 		{ mode = "n", keys = "]" },
--
-- 		-- Built-in completion
-- 		{ mode = "i", keys = "<C-x>" },
--
-- 		-- `g` key
-- 		{ mode = { "n", "x" }, keys = "g" },
--
-- 		-- Marks
-- 		{ mode = { "n", "x" }, keys = "'" },
-- 		{ mode = { "n", "x" }, keys = "`" },
--
-- 		-- Registers
-- 		{ mode = { "n", "x" }, keys = '"' },
-- 		{ mode = { "i", "c" }, keys = "<C-r>" },
--
-- 		-- Window commands
-- 		{ mode = "n", keys = "<C-w>" },
--
-- 		-- `z` key
-- 		{ mode = { "n", "x" }, keys = "z" },
-- 	},
--
-- 	clues = {
-- 		{ mode = "n", keys = "<Leader>0", desc = "+File_Layout" },
-- 		{ mode = "n", keys = "<Leader>f", desc = "+Find" },
-- 		{ mode = "n", keys = "<Leader>e", desc = "+Edit" },
-- 		{ mode = "n", keys = "<Leader>w", desc = "+Wiki" },
--
-- 		-- Enhance this by adding descriptions for <Leader> mapping groups
-- 		miniclue.gen_clues.square_brackets(),
-- 		miniclue.gen_clues.builtin_completion(),
-- 		miniclue.gen_clues.g(),
-- 		miniclue.gen_clues.marks(),
-- 		miniclue.gen_clues.registers(),
-- 		miniclue.gen_clues.windows(),
-- 		miniclue.gen_clues.z(),
-- 	},
--
-- 	-- Clue window settings
-- 	window = {
-- 		-- Floating window config
-- 		config = {},
-- 		-- Delay before showing clue window
-- 		delay = 0,
-- 		-- Keys to scroll inside the clue window
-- 		scroll_down = "<C-down>",
-- 		scroll_up = "<C-up>",
-- 	},
-- })
