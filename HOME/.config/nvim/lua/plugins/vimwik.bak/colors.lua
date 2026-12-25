local hl = vim.api.nvim_set_hl

hl(0, "VimwikiTodoWord",    { fg    = "#ff5555", bold = true, italic = true }) -- Rood
hl(0, "VimwikiDoneWord",    { fg    = "#50fa7b", bold = true, italic = true }) -- Groen
hl(0, "VimwikiPendingWord", { fg    = "#ffb86c", bold = true, italic = true }) -- Oranje
hl(0, "VimwikiHoldWord",    { fg    = "#bd93f9", bold = true, italic = true }) -- Paars
vim.api.nvim_create_autocmd("FileType", {
	pattern = "vimwiki",
	callback = function()
		vim.cmd([[
      syntax match VimwikiTodoWord    "\<TODO\>"
      syntax match VimwikiDoneWord    "\<DONE\>"
      syntax match VimwikiPendingWord "\<PENDING\>"
      syntax match VimwikiHoldWord    "\<HOLD\>"
    ]])
	end,
})
