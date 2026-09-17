return {
    'kevinhwang91/nvim-ufo',
    event = { 'BufReadPost', 'BufNewFile' },
    dependencies = { 'kevinhwang91/promise-async' },
    keys = {
        {
            'zR',
            function()
                require('ufo').openAllFolds()
            end,
            desc = 'Open all folds',
        },
        {
            'zM',
            function()
                require('ufo').closeAllFolds()
            end,
            desc = 'Close all folds',
        },
    },
    config = function()
        vim.opt.foldlevelstart = 99
        vim.wo.foldlevel = 99
        vim.wo.foldcolumn = '1'
        vim.wo.foldenable = true

        require('ufo').setup {
            provider_selector = function(bufnr, filetype, buftype)
                return { 'treesitter', 'indent' }
            end,
        }
    end,
}
