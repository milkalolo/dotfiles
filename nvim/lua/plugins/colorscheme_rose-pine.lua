require('rose-pine').setup({
  highlight_groups = {
    Type         = { fg = '#c4a7e7' },
    Typedef      = { fg = '#c4a7e7' },
    StorageClass = { fg = '#d98fc0' },
    Structure    = { fg = '#e0a3d4' },
    Label        = { fg = '#ebbcba' },

    ['@keyword.modifier'] = { fg = '#d98fc0' },

    -- LSP Semantic Tokens (überschreiben sonst nach dem LSP-Start)
    ['@lsp.type.modifier'] = { fg = '#d98fc0' },
    ['@lsp.type.keyword']  = { fg = '#d98fc0' },
  },
})

vim.cmd('colorscheme rose-pine')
