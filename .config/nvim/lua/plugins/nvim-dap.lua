return {
    "mfussenegger/nvim-dap",
    config = function()
        local dap = require("dap")
        vim.fn.sign_define('DapBreakpoint', { text = '●', texthl = 'DiagnosticSignError', linehl = 'DapBreakpointLine' })
        vim.fn.sign_define('DapBreakpointCondition', { text = '◆', texthl = 'DiagnosticSignError', linehl = 'DapBreakpointLine' })
        vim.fn.sign_define('DapStopped', {text = '→', texthl = 'DapStoppedText', linehl = 'DapStoppedLine' })

        dap.adapters.gdb = {
          type = "executable",
          command = "/usr/bin/gdb",
          args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
        }

        dap.adapters.codelldb = {
            type = 'executable',
            command = 'codelldb'
        }

        -- codelldb by default breaks on every thrown exception, even if the exception is then caught
        -- this disables the functionality
        dap.defaults.codelldb.exception_breakpoints = {}

        -- .vscode/launch.json uses "cppdbg" (the VS Code C/C++ extension debugger).
        -- Run those configurations with gdb and rename the options gdb calls differently.
        dap.adapters.cppdbg = function(callback, config)
          callback({
            type = "executable",
            command = config.miDebuggerPath or "/usr/bin/gdb",
            args = dap.adapters.gdb.args,
            enrich_config = function(cfg, on_config)
              local c = vim.deepcopy(cfg)
              c.stopAtBeginningOfMainSubprogram = c.stopAtEntry
              if c.environment then
                c.env = {}
                for _, e in ipairs(c.environment) do
                  c.env[e.name] = e.value
                end
              end
              if c.processId then
                c.pid = tonumber(c.processId)
              end
              if c.miDebuggerServerAddress then
                c.request = "attach"
                c.target = c.miDebuggerServerAddress
              end
              on_config(c)
            end,
          })
        end

        dap.configurations.c = {
          {
            name = "Launch",
            type = "codelldb",
            request = "launch",
            program = function()
              return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
            end,
            args = {}, -- provide arguments if needed
            cwd = "${workspaceFolder}",
            stopAtBeginningOfMainSubprogram = false,
          },
          {
            name = "Select and attach to process",
            type = "codelldb",
            request = "attach",
            program = function()
              return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
            end,
            pid = function()
              local name = vim.fn.input('Executable name (filter): ')
              return require("dap.utils").pick_process({ filter = name })
            end,
            cwd = '${workspaceFolder}'
          },
          {
            name = 'Attach to gdbserver :1234',
            type = 'codelldb',
            request = 'attach',
            target = 'localhost:1234',
            program = function()
              return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
            end,
            cwd = '${workspaceFolder}'
          }
        }
        dap.configurations.cpp = dap.configurations.c
        dap.configurations.rust = dap.configurations.c
    end
}
