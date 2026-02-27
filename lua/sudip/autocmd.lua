vim.api.nvim_create_autocmd("InsertEnter", {
  group = vim.api.nvim_create_augroup("ClearSearchOnInsert", { clear = true }),
  callback = function()
    vim.cmd("nohlsearch")
  end,
  desc = "Stop highlighting search terms when entering Insert Mode",
})

vim.api.nvim_create_autocmd("BufWritePost", {
  callback = function() vim.cmd("nohlsearch") end,
})
