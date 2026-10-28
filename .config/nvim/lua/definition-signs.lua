-- CLion-like gutter arrows for C/C++: clangd go-to-definition on a declaration returns the
-- definition and on a definition returns the declaration, so every function whose answer
-- points somewhere else gets an arrow ('→' in headers: implemented, '←' in sources: declared)
local ns = vim.api.nvim_create_namespace('definition_signs')

-- Method, Constructor, Function (LSP SymbolKind)
local function_kinds = { [6] = true, [9] = true, [12] = true }

local header_extensions = { h = true, hh = true, hpp = true, hxx = true, inl = true, ipp = true, tpp = true }

-- bumped on every refresh so late responses of an older refresh are dropped
local generation = {}

vim.api.nvim_set_hl(0, 'DefinitionSign', { link = 'Special', default = true })

local function collect_positions(symbols, out)
    for _, symbol in ipairs(symbols or {}) do
        if function_kinds[symbol.kind] then
            table.insert(out, (symbol.selectionRange or symbol.location.range).start)
        end
        collect_positions(symbol.children, out)
    end
    return out
end

local function refresh(buf)
    local client = vim.lsp.get_clients({ bufnr = buf, name = 'clangd' })[1]
    if not client then return end

    local gen = (generation[buf] or 0) + 1
    generation[buf] = gen
    local uri = vim.uri_from_bufnr(buf)

    client:request('textDocument/documentSymbol', { textDocument = { uri = uri } }, function(err, symbols)
        if err or generation[buf] ~= gen then return end

        local positions = collect_positions(symbols, {})
        local lines = {}
        local pending = #positions

        local function place_signs()
            if generation[buf] ~= gen or not vim.api.nvim_buf_is_valid(buf) then return end
            local ext = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ':e')
            local text = header_extensions[ext] and '→' or '←'
            vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
            for line in pairs(lines) do
                -- below diagnostics and lightbulb (10+) so an error is not hidden behind an arrow
                vim.api.nvim_buf_set_extmark(buf, ns, line, 0, { sign_text = text, sign_hl_group = 'DefinitionSign', priority = 9, strict = false })
            end
        end

        if pending == 0 then return place_signs() end

        for _, position in ipairs(positions) do
            local params = { textDocument = { uri = uri }, position = position }
            client:request('textDocument/definition', params, function(_, result)
                -- Location | Location[] | LocationLink[]
                if result and result.uri then result = { result } end
                local location = result and result[1]
                if location then
                    local target_uri = location.uri or location.targetUri
                    local target = location.range or location.targetSelectionRange
                    if target_uri ~= uri or target.start.line ~= position.line then
                        lines[position.line] = true
                    end
                end
                pending = pending - 1
                if pending == 0 then place_signs() end
            end, buf)
        end
    end, buf)
end

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client or client.name ~= 'clangd' then return end
        refresh(ev.buf)
        -- re-check on enter/save: the other half may have been added or removed meanwhile
        local group = vim.api.nvim_create_augroup('definition_signs_' .. ev.buf, { clear = true })
        vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost' }, {
            group = group,
            buffer = ev.buf,
            callback = function() refresh(ev.buf) end,
        })
    end,
})

-- background indexing finished: definitions in other files are known now
vim.api.nvim_create_autocmd('LspProgress', {
    pattern = 'end',
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client or client.name ~= 'clangd' then return end
        for _, win in ipairs(vim.api.nvim_list_wins()) do
            local buf = vim.api.nvim_win_get_buf(win)
            if vim.lsp.buf_is_attached(buf, client.id) then refresh(buf) end
        end
    end,
})
