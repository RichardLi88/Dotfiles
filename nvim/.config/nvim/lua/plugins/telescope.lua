return {
    'nvim-telescope/telescope.nvim',
    cmd = 'Telescope',
    keys = {
        {
            '<leader>ff',
            function()
                require('telescope.builtin').find_files()
            end,
            desc = 'Telescope find files',
        },
        {
            '<leader>fg',
            function()
                require('telescope.builtin').live_grep()
            end,
            desc = 'Telescope live grep',
        },
        {
            '<leader>fb',
            function()
                require('telescope.builtin').buffers()
            end,
            desc = 'Telescope buffers',
        },
        {
            '<leader>fh',
            function()
                require('telescope.builtin').help_tags()
            end,
            desc = 'Telescope help tags',
        },
    },
    dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-telescope/telescope-ui-select.nvim',
        'nvim-tree/nvim-web-devicons',
        {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make',
            cond = function()
                return vim.fn.executable 'make' == 1
            end,
        },
    },
    config = function()
        local telescope = require 'telescope'

        telescope.setup {
            pickers = {
                find_files = {
                    file_ignore_patterns = { 'node_modules', '%.git', '.venv', '__pycache__' },
                    hidden = true,
                },
            },
            extensions = {
                ['ui-select'] = require('telescope.themes').get_dropdown(),
            },
        }

        pcall(telescope.load_extension, 'fzf')
        telescope.load_extension 'ui-select'
    end,
}
