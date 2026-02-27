return {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
    	"nvim-telescope/telescope-file-browser.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    cmd = "Telescope",
    keys = {
    -- Search filenames
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find File" },
    
    -- Search text inside files (Requires ripgrep)
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Find Grep (Text)" },
    
    -- Search open buffers (tabs)
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find Buffer" },
    
    -- Search help documentation
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Find Help" },

    -- Open File Browser (from your earlier request)
    { "<leader>fp", ":Telescope file_browser<CR>", desc = "File Explorer" },
    
    -- Open File Browser at current file's path
    { "<leader>fe", ":Telescope file_browser path=%:p:h select_buffer=true<CR>", desc = "File Browser (Current Path)" },
  },
  config = function()
    local telescope = require("telescope")

    telescope.setup({
      defaults = {
      },
      extensions = {
        file_browser = {
          theme = "dropdown",
          hijack_netrw = true,
        },
      },
    })

    telescope.load_extension("file_browser")
    pcall(telescope.load_extension, "fzf")
  end,
}
