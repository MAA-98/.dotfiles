-- ~/.config/nvim/init.lua

-- Global leader keys must be set before plugins/keymaps load
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Core settings first
require("config.options")
require("config.diagnostics")
require("config.keymaps")

-- Plugins
require("config.lazy")
require("config.lsp")
require("config.treesitter")

vim.cmd.colorscheme("tokyonight")

vim.opt.scrolloff = 5
