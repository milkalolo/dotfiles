require("mason").setup()

require("mason-lspconfig").setup({
    automatic_enable = true,
})


-- Add LSP to Mason
require("mason-tool-installer").setup({
    ensure_installed = {
        "clangd",
        "lua_ls",
        "rust_analyzer",
        "jdtls",
    },
})


-- Configure LSPs
vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--completion-style=detailed",
    },
})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },

            diagnostics = {
                globals = {
                    "vim",
                },
            },

            workspace = {
                checkThirdParty = false,
            },

            telemetry = {
                enable = false,
            },
        },
    },
})

vim.lsp.config("rust_analyzer", {
        settings = {
                ["rust_analyzer"] = {
                        imports = {
                                granularity = {
                                        group = "module",
                                },
                                prefix = "self",
                        },
                        cargo = {
                                buildScripts = {
                                        enable = true,
                                },
                        },
                        procMacro = {
                                enable = true
                        },
                },
        },
})

vim.lsp.config("jdtls", {
        settings = {
                format = {
                        enabled = true,
                        settings = {
                                url = vim.uri_from_fname(
                                        vim.fn.expand("~/.config/nvim/java-formatter.xml")
                                ),
                                profile = "Prog",
                        },
                },
        },
})

-- enable LSPs
vim.lsp.enable("clangd")
vim.lsp.enable("lua_ls")
vim.lsp.enable("rust_analyzer")

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        local opts = { buffer = event.buf }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
    end,
})

vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
        vim.diagnostic.open_float(nil, { focus = false })
    end,
})
