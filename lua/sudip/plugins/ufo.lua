return {
  {
    "kevinhwang91/nvim-ufo",
    dependencies = {
      "kevinhwang91/promise-async"
    },
    config = function()
      -- Neovim options required by ufo
      vim.o.foldcolumn = '1'
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true

      -- Define provider selection priority
      require('ufo').setup({
        provider_selector = function(bufnr, filetype, buftype)
          return { 'lsp', 'indent' }
        end
      })
    end
  }
}
