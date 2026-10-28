return { 
    'folke/which-key.nvim', 
    event = 'VeryLazy',
    opts = {
        spec = {
            {'<leader>f', group = 'find'},
            {'<leader>c', group = 'code'},
            {'<leader>d', group = 'debug'},
            {'<leader>g', group = 'git'},
            {'<leader>x', group = 'lists'},
            {'<leader>t', group = 'toggle'},
            {'<leader>r', group = 'run'},
            {'<leader>a', group = 'ai'},
        }
    } 
}
