local lsp_files = {}
local lsp_dir = vim.fn.stdpath 'config' .. '/lsp/'

for _, file in ipairs(vim.fn.globpath(lsp_dir, '*.lua', false, true)) do
    local f = io.open(file, 'r')
    local first_line = f and f:read '*l' or ''
    if f then
        f:close()
    end
    -- Only include the file if it doesn't start with "-- disable"
    if not first_line:match '^%-%- disable' then
        local name = vim.fn.fnamemodify(file, ':t:r') -- `:t` gets filename, `:r` removes extension
        table.insert(lsp_files, name)
    end
end

vim.lsp.enable(lsp_files)

vim.cmd [[autocmd FileType * set formatoptions-=ro]]

vim.diagnostic.config {
    virtual_text = true,
    update_in_insert = true,
    underline = false,
    severity_sort = true,
    float = {
        focusable = true,
        style = 'minimal',
        border = 'rounded',
        source = true,
        header = '',
        prefix = '',
    },
    signs = {
        text = {
            [vim.diagnostic.severity.HINT] = ' ',
            [vim.diagnostic.severity.INFO] = ' ',
            [vim.diagnostic.severity.WARN] = ' ',
            [vim.diagnostic.severity.ERROR] = ' ',
        },
    },
}

vim.api.nvim_create_autocmd({ 'LspAttach' }, {
    desc = 'LSP actions',
    callback = function(args)
        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        if not client then
            return
        end

        ---[[ Lsp Keymaps
        local nmap = function(keys, func, desc)
            if desc then
                desc = 'LSP: ' .. desc
            end
            vim.keymap.set({ 'n', 'x' }, keys, func, { buffer = args.buf, noremap = true, silent = true, desc = desc })
        end

        local telescope = require 'telescope.builtin'
        nmap('gh', vim.lsp.buf.hover, 'Open hover')
        nmap('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
        nmap('gr', vim.lsp.buf.references, 'References')
        nmap('<leader>ds', telescope.lsp_document_symbols, '[D]ocument [S]ymbols')
        nmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
        nmap('<leader>ca', vim.lsp.buf.code_action, 'Code action')
        nmap('<leader>gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
        nmap('<leader>gI', vim.lsp.buf.implementation, '[G]oto [I]mplementation')
        -- nmap('<leader>D', telescope.lsp_type_definitions, 'Type [D]efinition')

        -- Diagnostics
        nmap('[d', function()
            vim.diagnostic.jump { count = -1, float = true }
        end, 'Goto prev diagnostic')
        nmap(']d', function()
            vim.diagnostic.jump { count = 1, float = true }
        end, 'Goto next diagnostic')

        nmap('<leader>d', vim.diagnostic.open_float, 'Open floating diagnostic message')
        nmap('<leader>q', vim.diagnostic.setloclist, 'Open diagnostics list')

        -- inlay hints
        nmap('<leader>lh', function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end, 'Toggle inlay hints')
    end,
})
