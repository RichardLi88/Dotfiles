local parsers = {
    'lua',
    'python',
    'javascript',
    'typescript',
    'vimdoc',
    'vim',
    'regex',
    'sql',
    'dockerfile',
    'toml',
    'json',
    'java',
    'go',
    'gitignore',
    'graphql',
    'yaml',
    'make',
    'cmake',
    'markdown',
    'markdown_inline',
    'bash',
    'tsx',
    'css',
    'html',
    'cpp',
    'c',
    'haskell'
}

return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    branch = 'main',
    build = ':TSUpdate',
    config = function()
        require('nvim-treesitter').install(parsers)

        local filetypes = {}
        for _, language in ipairs(parsers) do
            vim.list_extend(filetypes, vim.treesitter.language.get_filetypes(language))
        end

        vim.api.nvim_create_autocmd('FileType', {
            pattern = filetypes,
            callback = function()
                vim.treesitter.start()
            end,
        })
    end,
}
