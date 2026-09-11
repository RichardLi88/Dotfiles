return {
    '3rd/image.nvim',
    build = false, -- so that it doesn't build the rock https://github.com/3rd/image.nvim/issues/91#issuecomment-2453430239
    enabled = not vim.g.vscode,
    ft = 'markdown',
    opts = {
        processor = 'magick_cli',
        integrations = {
            markdown = {
                only_render_image_at_cursor = true,
                resolve_image_path = function(document_path, image_path, fallback)
                    local vault_dir = '/home/richard/Obsidian/'
                    -- Format path for Obsidian vault
                    if document_path:find(vault_dir, 1, true) then
                        local path_to_check = vault_dir .. '/' .. image_path
                        if vim.fn.file_readable(path_to_check) == 1 then
                            return path_to_check
                        end
                    end

                    local path_to_check = vault_dir .. '/assets/' .. image_path

                    if vim.fn.file_readable(path_to_check) == 1 then
                        return path_to_check
                    end

                    return fallback(document_path, image_path)
                end,
            },
        },
    },
}
