require("lualine").setup({
    options = {
        globalstatus = true,
        component_separators = "",
        section_separators = "",
    },

    sections = {
        lualine_a = {
            {
                "mode",
                fmt = function(str)
                return str:sub(1, 1)
            end,
            },
        },

        lualine_b = {
            "branch",
        },

        lualine_c = {
            {
                "filename",
                path = 1,
            },
        },

        lualine_x = {
            "diagnostics",
            "filetype",
        },

        lualine_y = {
            "progress",
        },

        lualine_z = {
            "location",
        },
    },
})
