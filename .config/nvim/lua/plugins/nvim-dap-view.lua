return {
    'igorlfs/nvim-dap-view',
    opts = {
        auto_toggle = true,
        winbar = {
            sections = {
                'watches',
                'scopes',
                'exceptions',
                'breakpoints',
                'threads',
                'repl',
                'disassembly'
            }
        }
    }
}
