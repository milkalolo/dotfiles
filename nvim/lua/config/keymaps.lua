local map = vim.keymap.set

-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Save
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })

-- Quit
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })

-- Clear search highlight
map("n", "<ESC>", "<cmd>nohlsearch<CR>", { desc = "Clear Search" })

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move left" })
map("n", "<C-j>", "<C-w>j", { desc = "Move down" })
map("n", "<C-k>", "<C-w>k", { desc = "Move up" })
map("n", "<C-l>", "<C-w>l", { desc = "Move right" })

-- Resize windows
map("n", "<C-Up>", "<cmd>resize -2<CR>")
map("n", "<C-Down>", "<cmd>resize +2<CR>")

map("n", "<C-Left>", "<cmd>vertical resize +2<CR>")
map("n", "<C-Right>", "<cmd>vertical resize -2<CR>")
-- Move selected text
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Keep cursor centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- open/close neo-tree
-- (the close keymap is defined within the neo-tree config)
map("n", "\\", "<Cmd>Neotree reveal<CR>", { desc = "NeoTree reveal", silent = true})

-- switch from terminal mode to normal mode via ESC
map("t", "<Esc>", [[<C-\><C-n>]])
