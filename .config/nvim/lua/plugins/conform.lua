return {
    'stevearc/conform.nvim',
    opts = {
        formatters_by_ft = {
            bash = { 'shfmt' },
            c = { 'clang-format' },
            cmake = { 'cmake-format' },
            cpp = { 'clang-format' },
            dockerfile = { 'dockerfmt' },
            json = { 'biome' },
            jsonc = { 'biome' },
            lua = { 'stylua' },
            make = { 'mbake' },
            markdown = { 'prettierd' },
            python = { 'ruff' },
            rust = { 'rustfmt', lsp_format = 'fallback' },
            shell = { 'shfmt' },
            toml = { 'tombi' },
            yaml = { 'yamlfmt' },
            ['yaml.compose'] = { 'yamlfmt' },
            ['yaml.gitlab'] = { 'yamlfmt' },
        },
    },
}
