require("catppuccin").setup({
	flavour = "mocha",


	transparent_background = false,


	integrations = {
		treesitter = true,
		native_lsp = {
			enabled = true,
		},
		telescope = true,
		lualine = true,
	},
})

vim.cmd.colorscheme "catppuccin-nvim"
