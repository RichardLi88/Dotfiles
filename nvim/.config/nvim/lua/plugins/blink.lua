return {
    'saghen/blink.cmp',
    dependencies = { 'rafamadriz/friendly-snippets' },
    version = '1.*',
    opts = {
        keymap = {
            preset = 'default',
        },
        appearance = {
            nerd_font_variant = 'mono',
        },
        completion = {
            documentation = { auto_show = false, auto_show_delay_ms = 500 },
            menu = {
                auto_show = true,
                draw = {
                    padding = 1,
                    components = {
                        kind_icon = {
                            text = function(ctx)
                                local icon = ctx.kind_icon
                                if vim.tbl_contains({ 'Path' }, ctx.source_name) then
                                    local dev_icon, _ = require('nvim-web-devicons').get_icon(ctx.label)
                                    if dev_icon then
                                        icon = dev_icon
                                    end
                                else
                                    icon = require('lspkind').symbolic(ctx.kind, {
                                        mode = 'symbol',
                                    })
                                end

                                return icon .. ctx.icon_gap
                            end,
                        },
                    },
                    columns = {
                        { 'kind_icon', 'label', 'label_description', gap = 1 },
                        { 'kind' },
                    },
                },
            },
        },
        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
            -- lua = { inherit_defaults = true },
        },
        fuzzy = { implementation = 'prefer_rust_with_warning' },
        cmdline = {
            keymap = { preset = 'inherit' },
            completion = { menu = { auto_show = true } },
        },
        signature = {
            window = { border = 'single' },
        },
    },
    opts_extend = { 'sources.default' },
}
