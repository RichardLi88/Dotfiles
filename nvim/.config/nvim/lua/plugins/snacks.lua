return {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        bigfile = { enabled = true },
        indent = {
            enabled = true,
            scope = {
                filter = function(buf)
                    return vim.bo[buf].buftype == ''
                        and vim.bo[buf].filetype ~= 'html'
                        and vim.b[buf].snacks_scope ~= false
                        and vim.g.snacks_scope ~= false
                end,
            },
        },
        picker = { enabled = true },
        quickfile = { enabled = true },
    },
}
