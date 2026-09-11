return {
    {
        'williamboman/mason.nvim',
        opts = {
            registries = {
                "github:mason-org/mason-registry",
                "github:Crashdummyy/mason-registry",
            },
        },
    },
    {
        'WhoIsSethDaniel/mason-tool-installer.nvim',
        opts = {

            ensure_installed = {
                -- lsp's

                'typescript-language-server',
                'bash-language-server',
                'lua-language-server',
                'yaml-language-server',
                'dockerfile-language-server',
                'basedpyright',
                'json-lsp',
                'css-lsp',
                'cssmodules-language-server',
                'sqlls',
                'html-lsp',
                'jdtls',
                'roslyn',
                'clangd',
                'haskell-language-server',

                -- formatters and linters

                'prettierd',          --ts/js formatter
                'prettier',           -- ts/js formatter
                -- 'stylua',             -- lua formatter
                'ruff',               -- Python linter and formatter
                'csharpier',

                -- debuggers
                'debugpy',
            },
            auto_update = true,
            run_on_start = true,
        },
    },
}
