-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- For conciseness
local opts = { noremap = true, silent = true }
local vset = vim.keymap.set

-- Disable the spacebar key's default behavior in Normal and Visual modes
vset({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Allow moving the cursor through wrapped lines with j, k
vset('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vset('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vset('v', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vset('v', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vset('n', '$', "v:count == 0 ? 'g$' : '$'", { expr = true, silent = true })
vset('n', '0', "v:count == 0 ? 'g0' : '0'", { expr = true, silent = true })
vset('n', '_', "v:count == 0 ? 'g^' : '^'", { expr = true, silent = true })

-- clear highlights
vset('n', '<esc>', ':noh<CR>', opts)

-- save file
vset('n', '<C-s>', '<cmd> w <CR>', opts)

-- save file without auto-formatting
vset('n', '<leader>sn', '<cmd>noautocmd w <CR>', opts)

-- quit file
vset('n', '<C-q>', '<cmd> q <CR>', opts)

-- delete single character without copying into register
vset('n', 'x', '"_x', opts)

-- Vertical scroll and center
vset('n', '<C-d>', '<C-d>zz', opts)
vset('n', '<C-u>', '<C-u>zz', opts)
vset('n', '<C-f>', '<C-f>zz', opts)
vset('n', '<C-b>', '<C-b>zz', opts)

-- Find and center
vset('n', 'n', 'nzzzv')
vset('n', 'N', 'Nzzzv')

-- Resize with arrows
vset('n', '<Up>', ':resize -2<CR>', opts)
vset('n', '<Down>', ':resize +2<CR>', opts)
vset('n', '<Left>', ':vertical resize -2<CR>', opts)
vset('n', '<Right>', ':vertical resize +2<CR>', opts)

-- Buffers
vset('n', '<Tab>', ':bnext<CR>', opts)
vset('n', '<S-Tab>', ':bprevious<CR>', opts)
vset('n', '<leader>x', ':Bdelete!<CR>', opts) -- close buffer

-- Window management
vset('n', '<leader>v', '<C-w>v', opts) -- split window vertically
vset('n', '<leader>h', '<C-w>s', opts) -- split window horizontally
vset('n', '<leader>se', '<C-w>=', opts) -- make split windows equal width & height
vset('n', '<leader>c', ':close<CR>', opts) -- close current split window

-- Navigate between splits
vset('n', '<C-A-[>', ':wincmd h<CR>', opts)
vset('n', '<C-A-]>', ':wincmd l<CR>', opts)

-- Stay in indent mode
vset('v', '<', '<gv', opts)
vset('v', '>', '>gv', opts)
vset('v', '<S-Tab>', '<gv', opts)
vset('v', '<Tab>', '>gv', opts)

-- Toggle Neotree
vset('n', '<C-;>', ':Neotree toggle<CR>', opts)

--jump to end/start of line
vset('i', '<A-H>', '<Esc>^i', opts)
vset('i', '<A-L>', '<Esc>$a', opts)
vset('n', '<A-H>', '^', opts)
vset('n', '<A-L>', '$', opts)

--move to the right/left in insert mode
vset('i', '<A-l>', '<Right>', opts)
vset('i', '<A-h>', '<Left>', opts)

--move up/down in insert mode
vset('i', '<A-j>', '<Down>', opts)
vset('i', '<A-k>', '<Up>', opts)

--keep last copied(yanked)
vset('v', 'p', '"_dP', opts)

--copy and paste in visual
vset('v', '<C-S-c>', '"+y', opts)

-- Buffers
vset('n', '<leader><Tab>', ':bnext<CR>', opts)
vset('n', '<leader>x', ':bdelete!<CR>', opts) -- close buffer
vset('n', '<leader>b', '<cmd> enew <CR>', opts) -- new buffer

--diagnostic keymaps
vset('n', '[d', vim.diagnostic.goto_prev, { desc = 'Go to previous diagnostic message' })
vset('n', ']d', vim.diagnostic.goto_next, { desc = 'Go to next diagnostic message' })
vset('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Open floating diagnostic message' })
vset('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostics list' })

-- -- Shift tab to go back in insert mode
-- vset('i', '<S-Tab>', '<C-d>', opts, { noremap = true })

-- visual mode copy stay highlighted
vset('v', 'y', '"+y', opts)

-- remove highlighting
vset('n', '<leader>/', ':noh<CR>', opts)

-- go back to end of last line
vset('i', '<A-;>', '<Esc>k$a', opts)
vset('n', '<A-;>', 'k$', opts)

-- copy line to next line
vset('i', '<A-J>', '<ESC>yypa', opts)
vset('i', '<A-K>', '<ESC>yyPa', opts)
vset('n', '<A-J>', 'yyp', opts)
vset('n', '<A-K>', 'yyp', opts)

-- move lines
vset('v', 'J', ":m '>+1<CR>gv=gv", opts)
vset('v', 'K', ":m '<-2<CR>gv=gv", opts)

-- paste over lines keep same copy
vset('x', '<leader>p', '"_dp')
