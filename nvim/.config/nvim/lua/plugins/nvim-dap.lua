return {
    {
        'mfussenegger/nvim-dap',
        dependencies = {
            'nvim-neotest/nvim-nio',
            'rcarriga/nvim-dap-ui',
        },
        keys = {
            {
                '<leader>db',
                function()
                    require('dap').toggle_breakpoint()
                end,
                desc = 'Toggle breakpoint',
            },
            {
                '<leader>dB',
                function()
                    require('dap').set_breakpoint()
                end,
                desc = 'Set conditional breakpoint',
            },
            {
                '<leader>dc',
                function()
                    require('dap').continue()
                end,
                desc = 'Continue debugging',
            },
        },
        config = function()
            local dap, dapui = require 'dap', require 'dapui'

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
        end,
    },
    {
        'mfussenegger/nvim-dap-python',
        ft = 'python',
        dependencies = {
            'mfussenegger/nvim-dap',
            'nvim-neotest/nvim-nio',
            'rcarriga/nvim-dap-ui',
        },
        keys = {
            {
                '<leader>dn',
                function()
                    require('dap-python').test_method()
                end,
                desc = 'Debug nearest Python test',
            },
        },
        config = function()
            local dap_python = require 'dap-python'

            local path = '~/.local/share/nvim/mason/packages/debugpy/venv/bin/python'

            dap_python.setup(path)
        end,
    },
}
