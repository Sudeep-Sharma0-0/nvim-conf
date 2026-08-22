local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- General UI and Appearance
opt.number = true
opt.relativenumber = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.laststatus = 3


-- Indentation and Wrapping
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.wrap = false

-- Search and Behaviour
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Performance and System
opt.updatetime = 250
opt.timeoutlen = 300
opt.clipboard = ""
opt.undofile = true
opt.splitright = true
opt.splitbelow = true
