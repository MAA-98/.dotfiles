-- ~/.config/nvim/lua/config/keymaps.lua

-- Normal mode movement
vim.keymap.set("n", "<Left>", "b", { noremap = true, silent = true })
vim.keymap.set("n", "<Right>", "e", { noremap = true, silent = true })

-- Buffer/window management
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>bd", "<cmd>bd<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>wq", "<cmd>wq<CR>", { noremap = true, silent = true })

-- LSP keybinds
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { noremap = true, silent = true })
vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { noremap = true, silent = true })

-- Diagnostics
local diag = require("config.diagnostics")

vim.keymap.set("n", "<leader>cpd", diag.copy_diag_at_cursor, {
  desc = "Copy diagnostics at cursor to + register",
})
