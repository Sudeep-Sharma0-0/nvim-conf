return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    --event = { "BufReadPre", "BufNewFile" },
    main = "nvim-treesitter.config",
    opts = {
      ensure_installed = {
        "go", "gomod", "javascript", "typescript", "lua",
        "html", "css", "sql", "markdown", "markdown_inline"
      },
      highlight = { enable = true, additional_vim_regex_highlighting = true },
      indent = { enable = true },
    },
  },
}
