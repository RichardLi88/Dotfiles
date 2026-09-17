return {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-tree/nvim-web-devicons',
        'MunifTanjim/nui.nvim',
    },
    cmd = 'Neotree',
    keys = {
        { '<C-;>', '<cmd>Neotree toggle<cr>', desc = 'Toggle Neotree' },
    },
    ---@module "neo-tree"
    ---@type neotree.Config?
    opts = {
        close_if_last_window = true,
        popup_border_style = 'rounded',
        filesystem = {
            filtered_items = {
                visible = true,
                hide_dotfiles = true,
                hide_gitignored = true,
                hide_hidden = true, -- windows only
                never_show = {
                    '.stfolder',
                    '__pycache__',
                    '.git',
                    'node_modules',
                },
                never_show_by_pattern = {
                    '.*cache*',
                },
            },
        },
    },
}
