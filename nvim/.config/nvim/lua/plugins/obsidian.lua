return {
    'epwalsh/obsidian.nvim',
    version = '*',
    lazy = true,
    ft = 'markdown',
    dependencies = {
        'nvim-lua/plenary.nvim',
    },
    opts = {
        workspaces = {
            {
                name = 'Notes',
                path = '~/Obsidian/',
            },
        },
        disable_frontmatter = true,
        attachments = {
            img_folder = 'assets/',
        },
        ui = {
            enable = false,
        },
    },
    config = function(_, opts)
        local obsidian = require 'obsidian'
        vim.keymap.set('n', '<leader>p', '<cmd>ObsidianPasteImg<CR>', { desc = 'Paste Image', silent = true, noremap = true })
        obsidian.setup(opts)
    end,
}
