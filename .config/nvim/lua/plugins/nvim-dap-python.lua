return {
    'mfussenegger/nvim-dap-python',
    dependencies = { 'mfussenegger/nvim-dap' },
    ft = 'python',
    config = function()
        require('dap-python').setup(vim.fn.stdpath('data') .. '/mason/bin/debugpy-adapter')
    end
}
