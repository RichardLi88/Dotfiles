return {
    'aaronik/treewalker.nvim',
    keys = {
        { '<A-k>',   '<cmd>Treewalker Up<cr>',        mode = { 'n', 'v' },           desc = 'Treewalker up' },
        { '<A-j>',   '<cmd>Treewalker Down<cr>',      mode = { 'n', 'v' },           desc = 'Treewalker down' },
        { '<A-h>',   '<cmd>Treewalker Left<cr>',      mode = { 'n', 'v' },           desc = 'Treewalker left' },
        { '<A-l>',   '<cmd>Treewalker Right<cr>',     mode = { 'n', 'v' },           desc = 'Treewalker right' },
        { '<A-S-k>', '<cmd>Treewalker SwapUp<cr>',    desc = 'Treewalker swap up' },
        { '<A-S-j>', '<cmd>Treewalker SwapDown<cr>',  desc = 'Treewalker swap down' },
        { '<A-S-h>', '<cmd>Treewalker SwapLeft<cr>',  desc = 'Treewalker swap left' },
        { '<A-S-l>', '<cmd>Treewalker SwapRight<cr>', desc = 'Treewalker swap right' },
    },
    opts = {
        highlight = true,
        highlight_duration = 250,
        highlight_group = 'CursorLine',
        jumplist = true,
    },
    config = function(_, opts)
        local treewalker = require 'treewalker'
        treewalker.setup(opts)
    end,
}
