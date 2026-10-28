return {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    opts = {
        ensure_installed = {
            'bash', 'c', 'cmake', 'comment', 'cpp', 'cuda', 'dockerfile', 'doxygen', 'git_config', 'git_rebase', 'gitattributes', 'gitcommit',
            'gitignore', 'glsl', 'json', 'make', 'markdown', 'markdown_inline', 'printf', 'python', 'rust', 'toml', 'yaml'
        },
    },
    config = function(_, opts)
        require('nvim-treesitter').setup(opts)
        vim.api.nvim_create_autocmd('FileType', {
            callback = function() pcall(vim.treesitter.start) end,
        })
    end
}
