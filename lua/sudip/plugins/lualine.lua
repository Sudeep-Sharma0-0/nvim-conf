return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      component_separators = "|",
      section_separators = "",
      globalstatus = true, -- Matches your opt.laststatus = 3
    },
  }
}
