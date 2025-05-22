---@type vim.lsp.Config
return {
    cmd = { 'yaml-language-server', '--stdio' },
    filetypes = { 'yaml', 'yaml.docker-compose', 'yaml.gitlab' },
    settings = {
        yaml = {
            hover = true,
            validate = false,
            completion = true,
            keyOrdering = false,
            format = { enabled = false },
        },
    },
}
