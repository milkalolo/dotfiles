local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
--
-- normal indentation: 8
-- proggen indentation: 4
opt.tabstop = 8
opt.shiftwidth = 8
opt.expandtab = true
opt.smartindent = true


-- Search
opt.ignorecase = true
opt.smartcase = true

-- UI
opt.termguicolors = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.showmode = false

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Scrolling
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Files
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- Cursor
opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"

-- Completion
opt.completeopt = { "menu", "menuone", "noselect" }

-- Clipboard
opt.clipboard = "unnamedplus"
