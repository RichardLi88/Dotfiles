if vim.g.vscode then
    require 'core.options'
    require 'core.keymaps'
    require 'core.snippets'
    require('config.lazy').setup {
        require 'plugins.flash',
        require 'plugins.snacks',
        require 'plugins.telescope',
    }
    return
end

require 'core.options'
require 'core.keymaps'
require 'core.snippets'
require 'core.lsp'
require('config.lazy').setup()
