return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        'nvim-telescope/telescope-dap.nvim'
    },
    config = function()
        require('telescope').setup({
            defaults = {
                layout_strategy = 'horizontal',
                layout_config = {
                    horizontal = {
                        width = 0.99,
                        height = 0.99,
                        preview_width = 0.6,
                        preview_cutoff = 120
                    },
                    vertical = {
                        width = 0.99,
                        height = 0.99,
                        preview_height = 0.6,
                    },
                }
            },

            pickers = {
                find_files = {
                    hidden = true,
                    no_ignore = true,
                    file_ignore_patterns = {
                        '^%.git/',
                    }
                },
                lsp_document_symbols = {
                    symbol_width = 30,
                    layout_config = large_layout,
                },
                lsp_dynamic_workspace_symbols = {
                    fname_width = 30,
                    symbol_width = 30,
                    layout_config = large_layout,
                }
            }
        })
        require('telescope').load_extension('fzf')
    end
}
