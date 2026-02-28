-- Location for lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Bootstrap lazy.nvim if it's not already installed
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim, passing in our list of plugins
require("lazy").setup({

	'folke/tokyonight.nvim',
	'nvim-treesitter/nvim-treesitter',
	lazy = 'false',
	build = 'TSUpdate'
})

vim.cmd.colorschema = 'tokyonight'
