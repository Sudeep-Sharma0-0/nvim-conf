-- Highlight text briefly after yanking
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({
      higroup = "IncSearch", -- The color group to use (IncSearch is usually a nice contrast)
      timeout = 150,         -- How long the highlight lasts (in milliseconds)
    })
  end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    -- Forces code blocks and variable fields within markdown/LSP hover windows to a distinct color
    vim.api.nvim_set_hl(0, "@markup.raw.inline.markdown_inline", { fg = "#FF9E64", bold = true })

    -- Targets standard parameter blocks inside markdown documents
    vim.api.nvim_set_hl(0, "@comment.documentation.parameter", { fg = "#E0AF68", bold = true })
  end,
})
