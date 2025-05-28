return {
    {
        'mfussenegger/nvim-dap',
        dependencies = {
            'nvim-neotest/nvim-nio',
            'rcarriga/nvim-dap-ui',
        },
        config = function()
            local dap, dapui = require 'dap', require 'dapui'
            local path = '~/.local/share/nvim/mason/packages/debugpy/venv/bin/python'

            dapui.setup()

            dap.listeners.before.attach.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.launch.dapui_config = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated.dapui_config = function()
                dapui.close()
            end
            dap.listeners.before.event_exited.dapui_config = function()
                dapui.close()
            end
            vim.keymap.set('n', '<Leader>db', dap.toggle_breakpoint, {})
            vim.keymap.set('n', '<Leader>dB', dap.set_breakpoint, {})
            vim.keymap.set('n', '<Leader>dc', dap.continue, {})
        end,
    },
    {
        'mfussenegger/nvim-dap-python',
        dependencies = {
            'mfussenegger/nvim-dap',
            'nvim-neotest/nvim-nio',
            'rcarriga/nvim-dap-ui',
        },
        config = function()
            local dap_python = require 'dap-python'

            local path = '~/.local/share/nvim/mason/packages/debugpy/venv/bin/python'

            vim.keymap.set('n', '<leader>dn', function()
                dap_python.test_method()
            end, { silent = true })
            dap_python.setup(path)
        end,
    },
}
