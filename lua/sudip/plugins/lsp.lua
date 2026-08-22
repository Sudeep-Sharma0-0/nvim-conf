return {
  {
    -- Neovim Lua API completion & diagnostics
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "luvit-meta/library", words = { "vim%.uv" } },
      },
    },
  },
  { "Bilal2453/luvit-meta", lazy = true },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      -- Diagnostic UI Configuration
      vim.diagnostic.config({
        virtual_text = {
          prefix = "●",
          spacing = 4,
        },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
          focused = false,
          style = "minimal",
          border = "rounded",
          source = "always",
          header = "",
          prefix = "",
        },
      })

      -- UI Borders for hover and signature help (Neovim 0.11+ compatible)
      local orig_hover = vim.lsp.handlers["textDocument/hover"]
      vim.lsp.handlers["textDocument/hover"] = function(err, result, ctx, config)
        config = config or {}
        config.border = "rounded"
        return orig_hover(err, result, ctx, config)
      end

      local orig_sig = vim.lsp.handlers["textDocument/signatureHelp"]
      vim.lsp.handlers["textDocument/signatureHelp"] = function(err, result, ctx, config)
        config = config or {}
        config.border = "rounded"
        return orig_sig(err, result, ctx, config)
      end

      require("mason").setup({
        ui = { border = "rounded" },
      })

      local mason_lspconfig = require("mason-lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- LSPs installed via Mason
      local mason_servers = {
        "gopls",
        "ts_ls",
        "lua_ls",
        "html",
        "cssls",
        "pyright",
        "clangd",
      }

      mason_lspconfig.setup({
        ensure_installed = mason_servers,
      })

      -- Buffer LspAttach Autocommand (Neovim 0.11+ Native Pattern)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
        callback = function(ev)
          local bufnr = ev.buf
          local client = vim.lsp.get_client_by_id(ev.data.client_id)

          local function opts(description)
            return { buffer = bufnr, remap = false, desc = "LSP: " .. description }
          end

          -- Navigation
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Go to Definition"))
          vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Go to Declaration"))
          vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts("Go to Implementation"))
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts("Go to References"))
          vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, opts("Go to Type Definition"))

          -- Documentation & Actions
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts("Hover Documentation"))
          vim.keymap.set("i", "<C-h>", vim.lsp.buf.signature_help, opts("Signature Help"))
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts("Code Action"))
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename Symbol"))

          -- Diagnostic Navigation (Neovim 0.11+ API)
          vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, opts("Go to Previous Issue"))
          vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, opts("Go to Next Issue"))
          vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts("Show Line Diagnostic"))

          -- Diagnostic Lists
          vim.keymap.set("n", "<leader>qG", vim.diagnostic.setqflist, opts("Open Global Diagnostic List"))
          vim.keymap.set("n", "<leader>ql", vim.diagnostic.setloclist, opts("Open Local Diagnostic List"))

          -- Manual Format Keymap
          if client and client:supports_method("textDocument/formatting", bufnr) then
            vim.keymap.set("n", "<leader>mp", function()
              vim.lsp.buf.format({ bufnr = bufnr })
            end, opts("Format Document (LSP)"))
          end
        end,
      })

      -- Server Configurations using Native vim.lsp.config (Neovim 0.11+)
      local servers = {
        gopls = {},
        ts_ls = {},
        html = {},
        cssls = {},
        pyright = {},
        clangd = {},
        lua_ls = {
          settings = {
            Lua = {
              workspace = { checkThirdParty = false },
              telemetry = { enable = false },
            },
          },
        },
      }

      for server, config in pairs(servers) do
        config.capabilities = capabilities
        vim.lsp.config[server] = config
        vim.lsp.enable(server)
      end

      -- Format on Save
      local format_augroup = vim.api.nvim_create_augroup("LspFormatting", { clear = true })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = format_augroup,
        callback = function(args)
          local clients = vim.lsp.get_clients({ bufnr = args.buf })
          for _, client in ipairs(clients) do
            if client:supports_method("textDocument/formatting", args.buf) then
              vim.lsp.buf.format({ bufnr = args.buf, id = client.id, async = false })
              break
            end
          end
        end,
      })
    end,
  },
}
