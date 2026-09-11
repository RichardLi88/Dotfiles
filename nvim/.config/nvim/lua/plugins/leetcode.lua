return {
    'kawre/leetcode.nvim',
    build = ':TSUpdate html',
    cmd = 'Leet',
    dependencies = {
        'nvim-telescope/telescope.nvim',
        'nvim-lua/plenary.nvim',
        'MunifTanjim/nui.nvim',
        '3rd/image.nvim',
    },
    opts = {
        lang = '"python3"',
        image_support = true,
    },
}
