return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        'nvim-telescope/telescope-dap.nvim'
    },
    config = function()
        require('telescope').setup({
            pickers = {
                find_files = {
                    hidden = true,
                    no_ignore = true,
                    file_ignore_patterns = {
                        '^%.git/',
                    }
                }
            }
        })
        require('telescope').load_extension('fzf')
    end
}
