return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      { "mason.nvim", opts = {} }, -- Portable package manager
      "mason-lspconfig.nvim",      -- Bridges mason and lspconfig
      "hrsh7th/cmp-nvim-lsp",      -- LSP source for nvim-cmp
      "L3MON4D3/LuaSnip",
      "rafamadriz/friendly-snippets"
    },
    config = function()
      local lspconfig = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      require("mason-lspconfig").setup({
        -- Add the servers you want installed by default here
        ensure_installed = { "lua_ls", "ts_ls", "basedpyright" },
        handlers = {
          function(server_name)
            lspconfig[server_name].setup({
              capabilities = capabilities,
            })
          end,
        },
      })

      require("luasnip.loaders.from_vscode").load()

      -- Global diagnostic keybindings
      vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = "Line Diagnostics" })
      vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = "Prev Diagnostic" })
      vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = "Next Diagnostic" })

      -- Use LspAttach to set keybindings only when a server is active
      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(event)
          local opts = { buffer = event.buf }
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
          vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
          vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)

          -- Format Command
          vim.keymap.set('n', '<leader>fc', function()
            vim.lsp.buf.format { async = true }
          end, opts)
        end,
      })
    end,
  }
}
