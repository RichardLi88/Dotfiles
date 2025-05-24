local lsp_files = {}
local lsp_dir = vim.fn.stdpath 'config' .. '/lsp/'

for _, file in ipairs(vim.fn.globpath(lsp_dir, '*.lua', false, true)) do
    local name = vim.fn.fnamemodify(file, ':t:r') -- `:t` gets filename, `:r` removes extension
    table.insert(lsp_files, name)
end

vim.lsp.enable(lsp_files)

vim.cmd [[autocmd FileType * set formatoptions-=ro]]

vim.diagnostic.config {
    virtual_text = true,
    update_in_insert = false,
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
        nmap('gr', vim.lsp.buf.references, '[G]oto [R]eferences')
        nmap('gI', vim.lsp.buf.implementation, '[G]oto [I]mplementation')
        nmap('ca', vim.lsp.buf.code_action, '[C]ode [A]ction')
        nmap('gd', vim.lsp.buf.definition, '[G]oto [D]efinition')
        nmap('<leader>ds', telescope.lsp_document_symbols, '[D]ocument [S]ymbols')
        nmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
        -- nmap('<leader>D', telescope.lsp_type_definitions, 'Type [D]efinition')

        -- Diagnostics
        nmap('<leader>dN', function()
            vim.diagnostic.jump { count = -1, float = true }
        end, 'Goto prev diagnostic')
        nmap('<leader>dn', function()
            vim.diagnostic.jump { count = 1, float = true }
        end, 'Goto next diagnostic')

        nmap('<leader>dm', vim.diagnostic.open_float, 'Open floating diagnostic message')
        nmap('<leader>q', vim.diagnostic.setloclist, 'Open diagnostics list')

        -- inlay hints
        nmap('<leader>lh', function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end, 'Toggle inlay hints')
    end,
})
