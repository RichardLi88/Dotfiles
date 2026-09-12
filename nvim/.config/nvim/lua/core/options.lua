vim.o.number = true
vim.o.relativenumber = true
vim.o.clipboard = 'unnamedplus'
vim.o.wrap = false
vim.o.linebreak = true
vim.o.autoindent = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.swapfile = false
vim.o.smartindent = true
vim.o.showtabline = 2
vim.o.termguicolors = true
vim.o.colorcolumn = '80'
vim.o.scrolloff = 5
vim.o.sidescrolloff = 20
vim.o.undofile = true

-- vim.api.nvim_create_autocmd('FileType', {
--     pattern = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
--     callback = function()
--         vim.bo.shiftwidth = 2
--         vim.bo.tabstop = 2
--         vim.bo.softtabstop = 2
--     end,
-- })
