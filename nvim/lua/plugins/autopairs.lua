local autopairs = require("nvim-autopairs")

autopairs.setup({
    check_ts = true,

    disable_filetype = {
        "TelescopePrompt",

    },

    fast_wrap = {
        map = "<M-e>",
        chars = {
            "{",
            "[",
            "(",
            '"',
            "'",
        },
    },
})
