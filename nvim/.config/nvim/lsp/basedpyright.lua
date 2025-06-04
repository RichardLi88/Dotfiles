---@type vim.lsp.Config
return {
    cmd = { 'basedpyright-langserver', '--stdio' },
    filetypes = { 'python' },
    root_markers = {
        'pyproject.toml',
        'setup.py',
        'setup.cfg',
        'requirements.txt',
        'Pipfile',
        'pyrightconfig.json',
        '.git',
    },
    settings = {
        basedpyright = {
            disableOrganizeImports = true,
            typeCheckingMode = 'basic',
        },
        python = {
            analysis = {
                ignore = { '*' },
            },
        },
    },
    on_attach = function(client, _)
        -- Disable diagnostics from basedpyright
        if client.name == 'basedpyright' then
            client.handlers['textDocument/publishDiagnostics'] = function() end
            vim.notify('Disabled diagnostics for BasedPyright', vim.log.levels.INFO)
        end
    end,
}
