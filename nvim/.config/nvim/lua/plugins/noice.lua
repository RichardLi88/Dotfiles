return {
    'folke/noice.nvim',
    cond = not vim.g.vscode,
    event = 'VeryLazy',
    dependencies = {
        'MunifTanjim/nui.nvim',
    },
    opts = {
        lsp = {
            override = {
                ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
                ['vim.lsp.util.stylize_markdown'] = true,
            },
            progress = {
                enabled = false,
            },
        },
        presets = {
            bottom_search = true,
            long_message_to_split = true,
            inc_rename = true,
            lsp_doc_border = true,
        },
        routes = {
            {
                view = 'notify',
                filter = {
                    event = 'msg_showmode',
                },
            },
            {
                filter = {
                    event = 'notify',
                    find = 'No information available',
                },
                opts = { skip = true },
            },
        },
    },
}
