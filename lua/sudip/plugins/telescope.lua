return {
  "nvim-telescope/telescope.nvim",
  lazy = false,
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-file-browser.nvim",
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>",  desc = "Find Files" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>",   desc = "Live Grep" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>",   desc = "Help Tags" },
    { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Project Diagnostics" },

    {
      "<leader>fe",
      function()
        local telescope = require("telescope")
        telescope.extensions.file_browser.file_browser({
          path = vim.fn.expand("%:p:h"),
          cwd = vim.fn.expand("%:p:h"),
          respect_gitignore = true,
          grouped = true,
        })
      end,
      desc = "File Browser (Current Buffer)",
    },
  },
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      path_display = { "smart" },
    },
    extensions = {
      file_browser = {
        hijack_netrw = true,
        grouped = true,

        mappings = {
          ["i"] = {
            ["<C-j>"] = require("telescope.actions").move_selection_next,
            ["<C-k>"] = require("telescope.actions").move_selection_previous,
          },
        },
      },
    },
  },
  config = function(_, opts)
    local telescope = require("telescope")

    telescope.setup(opts)

    telescope.load_extension("fzf")
    telescope.load_extension("file_browser")
  end,
}
