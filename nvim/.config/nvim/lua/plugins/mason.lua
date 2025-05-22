return {
  {
    'williamboman/mason.nvim',
    config = function()
      require('mason').setup()
    end,
  },
  {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    config = function()
      require('mason-tool-installer').setup {
        ensure_installed = {
          -- lsp's

          'typescript-language-server',
          'bash-language-server',
          'lua-language-server',
          'yaml-language-server',
          'dockerfile-language-server',
          'basedpyright',
          'clangd',
          'css-lsp',
          'sqlls',
          'html-lsp',

          -- formatters and linters

          'prettier',               -- ts/js formatter
          'stylua',                 -- lua formatter
          'clang-format',           -- c/c++ formatter
          'eslint_d',               -- ts/js linter
          'shfmt',                  -- Shell formatter
          'ruff',                   -- Python linter and formatter
        },
        auto_update = true,
        run_on_start = true,
      }
    end,
  },
}
