-- ─────────╮
-- init.lua │
-- ─────────┴───────────────────────────────────────────────────────────────────

local M = {}

-- Load the modules in the correct order
M.core = require('plugins.vimwiki.core')
M.html = require('plugins.vimwiki.html')
M.colors = require('plugins.vimwiki.colors')
M.keymaps = require('plugins.vimwiki.keymaps')
M.diary = require('plugins.vimwiki.diary')
M.autocmds = require('plugins.vimwiki.autocmds')
M.autocmds2 = require('plugins.vimwiki.autocmds2')


return M
