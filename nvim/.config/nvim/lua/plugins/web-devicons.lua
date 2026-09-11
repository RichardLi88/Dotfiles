return {
    'nvim-tree/nvim-web-devicons',
    lazy = true,
    config = function()
        require('nvim-web-devicons').set_icon {
            ['module.css'] = {
                icon = '',
                color = '#A020F0',
                name = 'module.css',
            },
        }

        require('nvim-web-devicons').set_default_icon('', '#2070F0', 65)
    end,
}
