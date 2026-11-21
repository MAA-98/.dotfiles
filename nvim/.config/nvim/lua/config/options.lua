-- ~/.config/nvim/lua/config/options.lua

-- NetRW
-- vim.g.netrw_liststyle = 3       -- tree view
vim.g.loaded_netrw = 1          -- disable netrw for neo-tree
vim.g.loaded_netrwPlugin = 1

-- General UI/options
vim.o.termguicolors = true
vim.opt.number = true           -- line numbers
vim.opt.shiftwidth = 2          -- indent with two spaces
vim.opt.tabstop = 2             -- tab shows as two spaces
vim.opt.expandtab = true        -- convert tabs to spaces
vim.opt.softtabstop = 2
-- vim.opt.smartindent = true
vim.opt.termguicolors = true    -- for true color support
vim.opt.updatetime = 300        -- Faster completion experience
vim.opt.signcolumn = "yes"       -- Keep signcolumn visible for git 
vim.opt.cursorline = true       -- Highlight current line

-- Useful on macOS for Homebrew-installed tools
vim.env.PATH = vim.env.PATH .. ":/opt/homebrew/bin"

-- Folding
vim.opt.foldmethod = "indent"
vim.opt.foldenable = true
vim.opt.foldlevel = 99              -- Folds deeper than 99 levels folded by default
vim.opt.fillchars:append({ fold = " " }) -- Use spaces instead of dots for the rest of indent line

