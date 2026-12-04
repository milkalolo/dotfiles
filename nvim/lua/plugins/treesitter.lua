require("nvim-treesitter").setup()

vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "c",
        "cpp",
        "h",
        "hpp",
        "lua",
        "python",
        "bash",
        "javascript",
        "typescript",
        "json",
        "markdown",
    },
    callback = function()
        vim.treesitter.start()
    end,
})
