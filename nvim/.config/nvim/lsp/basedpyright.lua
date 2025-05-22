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
            disableOrganiseImports = true,
            typeCheckingMode = 'basic',
            analysis = {
                ignore = { '*' },
            },
        },
    },
}

-- -- for analysis
-- diagnosticSeverityOverrides = {
--     reportAttributeAccessIssue = false,
-- },
-- autoSearchPaths = true,
-- useLibraryCodeForTypes = true,
-- diagnosticMode = 'openFilesOnly',
