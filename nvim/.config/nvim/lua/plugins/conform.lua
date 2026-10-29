return {
    'stevearc/conform.nvim',
    dependencies = { 'mason.nvim' },
    cmd = { 'ConformInfo' },
    event = 'BufWritePre',
    keys = {
        {
            '<leader>fm',
            function()
                require('conform').format { async = true }
                vim.notify('Formatting!', vim.log.levels.INFO)
            end,
            mode = '',
            desc = 'Format buffer',
        },
    },
    opts = {
        formatters_by_ft = {

            c = { 'clang_format' },
            cpp = { 'clang_format' },
            -- lua = { 'stylua' },
            javascript = { 'prettierd', 'prettier', stop_after_first = true },
            typescript = { 'prettierd', 'prettier', stop_after_first = true },
            javascriptreact = { 'prettierd', 'prettier', stop_after_first = true },
            typescriptreact = { 'prettierd', 'prettier', stop_after_first = true },
            css = { 'prettierd', 'prettier', stop_after_first = true },
            html = { 'prettierd', 'prettier', stop_after_first = true },
            yaml = { 'prettierd', 'prettier', stop_after_first = true },
            json = { 'prettierd', 'prettier', stop_after_first = true },
            markdown = { 'prettier', stop_after_first = true },
            cs = { "csharpier_richard" },
            -- java = { 'google-java-format' },
        },
        formatters = {
            csharpier_richard = {
                command = "csharpier",
                args = {
                    "format",
                    "--write-stdout"
                },
                to_stdin = true,
            },
        },
        default_format_opts = {
            lsp_format = 'fallback',
        },
        format_on_save = {
            timeout_ms = 500,
        },
    },
}
