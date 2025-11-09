return {
    {
        'williamboman/mason.nvim',
        opts = {},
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

                -- formatters and linters

                'prettierd',          --ts/js formatter
                'prettier',           -- ts/js formatter
                -- 'stylua',             -- lua formatter
                'shfmt',              -- Shell formatter
                'google-java-format', -- java formatter

                'ruff',               -- Python linter and formatter

                'eslint_d',           -- ts/js linter

                -- debuggers
                'debugpy',
            },
            auto_update = true,
            run_on_start = true,
        },
    },
}
