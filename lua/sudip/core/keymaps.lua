local map = vim.keymap.set

map({ "n", "v" }, "<Space>", "<Nop>", { silent = true })
map("v", "Y", '"+y', { desc = "Copy selection to system clipboard" })
map("i", "jjj", "<Esc>", { desc = "Exit Insert Mode" })

-- Resize virtual windows with Ctrl + r + h/j/k/l
map("n", "<C-r>h", "<C-w><", { desc = "Resize window left" })
map("n", "<C-r>j", "<C-w>+", { desc = "Resize window down" })
map("n", "<C-r>k", "<C-w>-", { desc = "Resize window up" })
map("n", "<C-r>l", "<C-w>>", { desc = "Resize window right" })

-- Use leader + r for redo (since Ctrl+r is now used for resize)
map("n", "<Leader>r", "<C-r>", { desc = "Redo" })

-- Navigate between windows with Ctrl + r + arrows (instead of Ctrl+w)
map("n", "<C-r><Left>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-r><Down>", "<C-w>j", { desc = "Go to bottom window" })
map("n", "<C-r><Up>", "<C-w>k", { desc = "Go to top window" })
map("n", "<C-r><Right>", "<C-w>l", { desc = "Go to right window" })
