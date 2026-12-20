-- enable codelens
vim.lsp.codelens.enable()

-- enable inlay hints on neovim startup
vim.lsp.inlay_hint.enable()

-- lsp symbol highlighting
vim.o.updatetime = 250 -- CursorHold delay in ms (default is 4000)

-- vim.api.nvim_create_autocmd('LspAttach', {
--   callback = function(ev)
--     local client = vim.lsp.get_client_by_id(ev.data.client_id)
--     if not (client and client:supports_method('textDocument/documentHighlight', ev.buf)) then return end
--     local group = vim.api.nvim_create_augroup('lsp_highlight_' .. ev.buf, { clear = true })
--     vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, { group = group, buffer = ev.buf, callback = vim.lsp.buf.document_highlight })
--     vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, { group = group, buffer = ev.buf, callback = vim.lsp.buf.clear_references })
--   end,
-- })

-- lua
vim.lsp.config('lua_ls', {
    cmd = { 'lua-language-server' },
    filetypes = { 'lua' },
    root_markers = { '.luarc.json', '.luarc.jsonc', '.git', 'init.lua' },
})

-- python
vim.lsp.config('basedpyright', {
    cmd = { 'basedpyright-langserver', '--stdio' },
    filetypes = { 'python' },
    root_markers = { '.venv', 'venv', 'setup.py', 'main.py', 'pyproject.toml', '.git' }
})

vim.lsp.config('ruff', {
    cmd = { 'ruff', 'server' },
    filetypes = { 'python' },
    root_markers = { '.venv', 'venv', 'setup.py', 'main.py', 'pyproject.toml', '.git' },
})


-- bash
vim.lsp.config('bash-language-server', {
    cmd = { 'bash-language-server', 'start' },
    filetypes = { 'sh', 'bash' },
    root_markers = { '.git' }
})

-- gitlab ci
vim.lsp.config('gitlab_ci_ls', {
    cmd = { 'gitlab-ci-ls' },
    filetypes = { 'yaml.gitlab', 'yaml' },
    root_markers = { '.gitlab-ci.yml', '.gitlab-ci.yaml', '.git' },
})

-- make
vim.lsp.config('make-ls', {
    cmd = { 'make-ls' },
    filetypes = { 'make' },
    root_markers = { 'Makefile', 'makefile', 'GNUmakefile', '.git' }

})

-- cmake
vim.lsp.config('neocmakelsp', {
    cmd = { 'neocmakelsp', 'stdio' },
    filetypes = { 'cmake' },
    root_markers = { 'CMakePresets.json', 'CTestConfig.cmake', 'CMakeLists.txt', 'cmake', '.git' },
    capabilities = {
        workspace = {
            didChangeWatchedFiles = {
                dynamicRegistration = true,
                relativePatternSupport = true,
            },
        },
    },
    init_options = {
        format = { enable = true },
        lint = { enable = true },
        scan_cmake_in_package = true,
        semantic_token = false,  -- keep false if treesitter handles highlighting
    },
})

-- clangd
vim.lsp.config('clangd', {
    cmd = {
        'clangd',
        '--background-index',
        '--clang-tidy',
        '--header-insertion=never',
        '--completion-style=detailed',
    },
    filetypes = { 'c', 'cpp', 'cuda' },
    root_markers = { 'compile_commands.json', 'compile_flags.txt', '.git' },
    on_attach = function(client)
        vim.lsp.on_type_formatting.enable(true, {
            client_id = client.id,
    })
end,
})

-- rust
vim.lsp.config('rust-analyzer', {
    cmd = { 'rust-analyzer' },
    filetypes = { 'rust' },
    root_markers = { 'Cargo.toml', '.git' }
})

-- json
vim.lsp.config('jsonls', {
    cmd = { 'vscode-json-language-server', '--stdio' },
    filetypes = { 'json', 'jsonc' },
    root_markers = { '.git' },
    settings = {
        json = {
          schemas = require('schemastore').json.schemas(),
          validate = { enable = true },
        },
    },
})

-- docker (autocompletion for compose files)
vim.lsp.config('docker-language-server', {
    cmd = { 'docker-language-server', 'start', '--stdio' },
    filetypes = { 'dockerfile', 'yaml.compose' },
    get_language_id = function(_, ftype)
        if ftype == 'yaml.compose' then
            return 'dockercompose'
        elseif ftype == 'dockerfile' then
            return 'dockerfile'
        end
    end,
    root_markers = { 'docker-compose.yaml', 'docker-compose.yml', 'Containerfile', 'Dockerfile', '.git' }
})

-- docker (autocompletion for Container files)
vim.lsp.config('dockerls', {
    cmd = { 'docker-langserver', '--stdio' },
    filetypes = { 'dockerfile' },
    root_markers = { 'Dockerfile', 'Containerfile', '.git' }
})

-- yaml
vim.lsp.config('yaml-language-server', {
    cmd = { 'yaml-language-server', '--stdio' },
    filetypes = { 'yaml', 'yaml.compose', 'yaml.gitlab' },
    root_markers = { '.git' }
})

-- markdown
vim.lsp.config('marksman', {
    cmd = { 'marksman', 'server' },
    filetypes = { 'markdown' },
    root_markers = { '.git' },
})

-- toml
vim.lsp.config('tombi', {
    cmd = { 'tombi', 'lsp', },
    filetypes = { 'toml' },
    root_markers = { '.git' }
})

-- glsl
vim.lsp.config('glsld', {
    cmd = { 'glsld' },
    filetypes = { 'glsl' },
    root_markers = { '.git' }
})

-- Enable all configured servers
vim.lsp.enable({
    'lua_ls',
    'basedpyright',
    'ruff',
    'bash-language-server',
    'gitlab_ci_ls',
    'make-ls',
    'neocmakelsp',
    'clangd',
    'rust-analyzer',
    'jsonls',
    'docker-language-server',
    'dockerls',
    'yaml-language-server',
    'marksman',
    'tombi',
    'glsld',
})

