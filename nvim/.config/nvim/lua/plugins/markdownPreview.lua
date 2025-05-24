return {
    'iamcco/markdown-preview.nvim',
    build = 'cd app && npm install',
    init = function()
        vim.g.mkdp_filetypes = { 'markdown' }
    end,
    config = function()
        vim.g.mkdp_images_path = '/home/richard/Obsidian'
        vim.keymap.set('n', '<Leader>mp', '<Plug>MarkdownPreview', { desc = 'Markdown Preview' })
    end,
}
