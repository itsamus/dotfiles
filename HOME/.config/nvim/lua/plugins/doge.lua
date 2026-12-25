local doge_install_path = vim.fn.stdpath("data") .. "/site/pack/core/opt/vim-doge"
local doge_helper = doge_install_path .. "/bin/vim-doge-helper"

vim.g.doge_install_path = doge_install_path
if vim.fn.executable(doge_helper) ~= 1 then
    vim.notify("vim-doge-helper not found at: " .. doge_helper, vim.log.levels.WARN)
end

vim.g.doge_enable_mappings = 1
vim.g.doge_mapping = "<Leader>d"
vim.g.doge_buffer_mappings = 1
vim.g.doge_comment_interactive = 1
vim.g.doge_mapping_comment_jump_forward = "<Tab>"
vim.g.doge_mapping_comment_jump_backward = "<S-Tab>"
vim.g.doge_comment_jump_wrap = 1
