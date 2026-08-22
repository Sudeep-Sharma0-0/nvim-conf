return {
  {
    "numToStr/Comment.nvim",
    event = { "BufReadPost", "BufNewFile" },
  },

  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      signs = true,
      keywords = {
        FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
        TODO = { icon = " ", color = "info" },
        HACK = { icon = " ", color = "warning" },
        WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
        PERF = { icon = " ", color = "default", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
        NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
      },
      highlight = {
        multiline = true, -- Enable highlighting for multiple lines
        before = "",      -- "fg" or "bg" or empty
        keyword = "wide", -- "fg", "bg", "wide"
        after = "fg",     -- "fg" or "bg" or empty
      },
    },
    keys = {
      -- Navigation between your tasks
      { "]t",         function() require("todo-comments").jump_next() end, desc = "Next TODO" },
      { "[t",         function() require("todo-comments").jump_prev() end, desc = "Previous TODO" },
      -- Telescope integration to see all project tasks
      { "<leader>st", "<cmd>TodoTelescope<cr>",                            desc = "Search TODOs" },
      { "<leader>xt", "<cmd>TodoTrouble<cr>",                              desc = "TODOs (Trouble)" },
    },
  },
}
