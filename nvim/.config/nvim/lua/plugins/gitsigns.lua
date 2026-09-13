-- Adds git related signs to the gutter, as well as utilities for managing changes
-- to view all line blame do `:Gitsigns blame`
return {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
        current_line_blame = true,
        current_line_blame_opts = {
            delay = 0,
        },
        current_line_blame_formatter = '     <author>, <author_time:%Y-%m-%d %H: %M> - <summary>'
    },
}
