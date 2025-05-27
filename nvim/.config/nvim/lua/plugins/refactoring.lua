return {
    'ThePrimeagen/refactoring.nvim',
    dependencies = {
        { 'nvim-lua/plenary.nvim' },
        { 'nvim-treesitter/nvim-treesitter' },
    },
    config = function()
        local refactoring = require 'refactoring'

        refactoring.setup {
            show_success_message = true,
        }

        vim.keymap.set({ 'n', 'x' }, '<leader>rr', function()
            require('refactoring').select_refactor()
        end)
    end,
}
