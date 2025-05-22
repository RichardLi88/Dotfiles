return {
    '3rd/image.nvim',
    build = false, -- so that it doesn't build the rock https://github.com/3rd/image.nvim/issues/91#issuecomment-2453430239
    enabled = not vim.g.vscode,
    opts = {
        processor = 'magick_cli',
        integrations = {
            markdown = {
                only_render_image_at_cursor = true,
                resolve_image_path = function(document_path, image_path, fallback)
                    local working_dir = vim.fn.getcwd()
                    -- Format image path for Obsidian notes
                    if working_dir:find '~/Obsidian' then
                        return working_dir .. '/assets/' .. image_path
                    end
                    return fallback(document_path, image_path)
                end,
            },
        },
    },
}
