-- ~/.config/nvim/lua/config/treesitter.lua

require("nvim-treesitter").install({
  "bash",
  "css",
  "hcl",
  "html",
  "javascript",
  "json",
  "lua",
  "tsx",
  "typescript",
  "yaml",
  "regex",
  "markdown",
  "markdown_inline",
})

-- Filetype aliases
vim.treesitter.language.register("tsx", "typescriptreact")
vim.treesitter.language.register("javascript", "javascriptreact")
vim.treesitter.language.register("hcl", "terraform")

vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "html",
    "css",
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "json",
    "yaml",
    "bash",
    "lua",
    "terraform",
    "hcl",
  },
  callback = function(ev)
    vim.treesitter.start(ev.buf)
  end,
})
