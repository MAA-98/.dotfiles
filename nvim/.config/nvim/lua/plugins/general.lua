return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
  },
  -- Core autocompletion framework: nvim-cmp
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      -- LSP source for nvim-cmp (completions from language servers)
      "hrsh7th/cmp-nvim-lsp",
      -- Buffer words source (fuzzy text completion from open buffers)
      "hrsh7th/cmp-buffer",
      -- File system path completions
      "hrsh7th/cmp-path",
      -- Snippet engine
      "L3MON4D3/LuaSnip",
      -- Snippet completions source for nvim-cmp
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          -- Required to expand snippets with luasnip
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          -- Scroll docs up/down with Ctrl-d/f
          ["<C-d>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          -- Trigger completion menu with Ctrl-Space
          ["<C-Space>"] = cmp.mapping.complete(),
          -- Confirm selection with Enter
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          -- Tab and Shift-Tab to navigate completion items and snippets
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }), 
        -- Sources for completions
        sources = {
          { name = "nvim_lsp" },  -- language server completions
          { name = "luasnip" },   -- snippet completions
          { name = "buffer" },    -- buffer words completions
          { name = "path" },      -- filesystem path completions
        },
      })
    end,
  },
  -- Installs Tree-sitter parsers and query files.
  -- Highlighting itself is enabled by config/treesitter.lua.
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
  },
  -- Git gutter signs showing added/removed/changed lines in sign column
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      local gitsigns = require("gitsigns")

        gitsigns.setup({
        attach_to_untracked = true,
        on_attach = function(bufnr)
          local function map(keys, fn, desc)
            vim.keymap.set("n", keys, fn, {
              buffer = bufnr,
              desc = desc,
            })
          end
  
          map("]g", function()
            gitsigns.nav_hunk("next")
          end, "Next Git change")
  
          map("[g", function()
            gitsigns.nav_hunk("prev")
          end, "Previous Git change")
  
          map("<leader>gp", gitsigns.preview_hunk, "Preview Git change")
          map("<leader>gdv", gitsigns.diffthis, "Diff current file")
        end,
      })
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require('telescope').setup{
        defaults = {
        vimgrep_arguments = {
          "rg",
          "--color=never",
          "--no-heading",
          "--with-filename",
          "--line-number",
          "--column",
          "--smart-case",
          "--hidden", -- include hidden files
          "--glob",
          "!.git/", -- skip git internals
        },
     	  find_command = { "fd", "--hidden" },
          file_ignore_patterns = { "_deps", "%.git/", "build/", "%.DS_Store" }
        },
        pickers = {
          find_files = {
            hidden = true,
          }
        }
      }
 
      -- Keymaps for Telescope pickers
      local opts = { noremap=true, silent=true }
      vim.api.nvim_set_keymap('n', '<leader>ff', "<cmd>Telescope find_files<cr>", opts)
      vim.api.nvim_set_keymap('n', '<leader>fg', "<cmd>Telescope live_grep<cr>", opts) -- grep needs some engine to work with
      vim.api.nvim_set_keymap('n', '<leader>fb', "<cmd>Telescope buffers<cr>", opts)
      vim.api.nvim_set_keymap('n', '<leader>fh', "<cmd>Telescope help_tags<cr>", opts)
    end,
  },
}
