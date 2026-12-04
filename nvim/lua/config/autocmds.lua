local group = vim.api.nvim_create_augroup("UserConfig", {})

-- Highlight text when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	group = group,
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Remove trailing whitespaces
vim.api.nvim_create_autocmd("BufWritePre", {
	group = group,
	pattern = "*",
	callback = function()
		local view = vim.fn.winsaveview()

		vim.cmd([[%s/\s\+$//e]])

		vim.fn.winrestview(view)
	end,
})

-- use indentation 4 for java files (programmieren1)
vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function ()
            vim.opt_local.shiftwidth = 4
            vim.opt_local.tabstop = 4
            vim.opt_local.softtabstop = 4
            vim.opt_local.expandtab = true
        end,
})
