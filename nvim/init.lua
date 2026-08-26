-- ~/.config/nvim/init.lua

require("config.options")
require("config.keymaps")
require("config.autocmds")

vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin"},
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/hrsh7th/nvim-cmp",
	"https://github.com/hrsh7th/cmp-nvim-lsp",
	"https://github.com/hrsh7th/cmp-buffer",
	"https://github.com/hrsh7th/cmp-path",
	"https://github.com/L3MON4D3/LuaSnip",
	"https://github.com/saadparwaiz1/cmp_luasnip",
	"https://github.com/windwp/nvim-autopairs",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
})

require("plugins.colorscheme")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.completion")
require("plugins.autopairs")
require("plugins.telescope")
require("plugins.ui")
