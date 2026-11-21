-- ~/.config/nvim/lua/config/lsp.lua

-- vim.lsp.log.set_level("debug") -- Optional, makes LSP logs verbose for debugging

--[[
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
    "--cross-file-rename",
  },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  init_options = {
    clangdFileStatus = true,
    usePlaceholders = true,
    completeUnimported = true,
    semanticHighlighting = true,
  },
  on_attach = function()
    print("Attached to clangd LSP")
  end,
})

vim.lsp.enable("clangd")

local function pyright_root(fname)
  local path = fname
  if type(path) == "number" then
    path = vim.api.nvim_buf_get_name(path)
  end
  if not path or path == "" then
    return nil
  end

  local root_files = { "pyrightconfig.json", ".git" }
  local found = vim.fs.find(root_files, { path = path, upward = true })
  if found and #found > 0 then
    return vim.fs.dirname(found[1])
  end
  return nil
end

vim.lsp.config("pyright", {
  cmd = { "/opt/homebrew/bin/pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_dir = pyright_root,
  on_attach = function()
    print("Attached to Pyright LS")
  end,
})

vim.lsp.enable("pyright")
--]]

local capabilities = require("cmp_nvim_lsp").default_capabilities()

vim.lsp.config("tsserver", {
  cmd = function(dispatchers, config)
    local root_dir = config.root_dir

    -- Prefer the server committed to the current project, if present.
    if root_dir then
      local local_cmd = vim.fs.joinpath(
        root_dir,
        "node_modules",
        ".bin",
        "typescript-language-server"
      )

      if vim.fn.executable(local_cmd) == 1 then
        return vim.lsp.rpc.start({ local_cmd, "--stdio" }, dispatchers)
      end
    end

    -- Fall back to a globally installed server.
    return vim.lsp.rpc.start(
      { "typescript-language-server", "--stdio" },
      dispatchers
    )
  end,
  filetypes = {
    "typescript",
    "typescriptreact",
    "javascript",
    "javascriptreact",
  },
  root_markers = {
    {
      "package.json",
      "tsconfig.json",
      "jsconfig.json",
      "package-lock.json",
      "pnpm-lock.yaml",
      "yarn.lock",
      "bun.lock",
      "bun.lockb",
    },
    ".git",
  },
  capabilities = capabilities,
  init_options = {
    hostInfo = "neovim",
  },
  on_attach = function()
    print("Attached to TypeScript LS")
  end,
})

vim.lsp.config("terraformls", {
  cmd = { "terraform-ls", "serve" },
  filetypes = { "terraform", "terraformvars" },
  root_markers = { ".terraform", ".git", "*.tf", "main.tf" },
  on_attach = function()
    print("Attached to Terraform LSP")
  end,
})

vim.lsp.enable({ "tsserver", "terraformls" })
