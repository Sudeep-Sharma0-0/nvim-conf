return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- Load this first so the UI is themed immediately
    lazy = false,    -- Don't lazy load the main theme
    config = function()
      require("catppuccin").setup({
        flavour = "mocha", -- latte, frappe, macchiato, mocha
        transparent_background = false,
        term_colors = true,
        integrations = {
          cmp = true,
          gitsigns = true,
          nvimtree = true,
          treesitter = true,
          notify = true,
          mini = {
            enabled = true,
            indentscope_color = "",
          },
          -- Integration for your other plugins
          which_key = true,
          telescope = {
            enabled = true,
            -- style = "nvchad" -- Optional: gives telescope a sleek look
          },
        },
      })

      -- Set the colorscheme
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
