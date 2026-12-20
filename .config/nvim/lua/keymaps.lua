-- like require but a lazy version that does not break lazy loading of plugins
local function require_lazy(modname)
    return setmetatable({}, {
      __index = function(_, k)
        local loaded = package.loaded[modname]
        if loaded and type(loaded) == "table" then
          return loaded[k]
        end
        return function(...)
          local m = require(modname)
          local val = m[k]
          if type(val) == "function" then
            return val(...)
          end
          return val
        end
      end,
    })
end

-- Clear search highlights when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = "Clear search highlights" })

-- code
vim.keymap.set('n', ']e', function() vim.diagnostic.jump({ count = vim.v.count1, severity = vim.diagnostic.severity.ERROR }) end, { desc = 'Next error' })
vim.keymap.set('n', '[e', function() vim.diagnostic.jump({ count = -vim.v.count1, severity = vim.diagnostic.severity.ERROR }) end, { desc = 'Previous error' })

vim.keymap.set({ 'n', 'v' }, '<leader>cf', function()
    require('conform').format({
        lsp_format = 'fallback',
        async = false,
        timeout_ms = 500,
    })
end, { desc = 'Format file or range (in visual mode)' })

vim.keymap.set('n', '<leader>cv', function() require('venv-selector.gui').open() end, { desc = 'Select Python VirtualEnv' }) 

local snacks = require_lazy('snacks')
vim.keymap.set({'n'}, '[[', function() snacks.words.jump(-vim.v.count1) end)
vim.keymap.set({'n'}, ']]', function() snacks.words.jump(vim.v.count1) end)

local treesitter_context = require_lazy('treesitter-context')
vim.keymap.set("n", "[x", function() treesitter_context.go_to_context(vim.v.count1) end, { silent = true, desc = 'Parent context' })

local treesitter_swap = require_lazy('nvim-treesitter-textobjects.swap')
vim.keymap.set('n', '<leader>cs', function() treesitter_swap.swap_next('@parameter.inner', 'textobjects') end, { desc = 'Move argument right' })
vim.keymap.set('n', '<leader>cS', function() treesitter_swap.swap_previous('@parameter.inner', 'textobjects') end, { desc = 'Move argument left' })

local treesitter_move = require_lazy('nvim-treesitter-textobjects.move')
vim.keymap.set({ 'n', 'x', 'o' }, ']f', function() treesitter_move.goto_next_start('@function.outer', 'textobjects') end, { desc = 'Next function' })
vim.keymap.set({ 'n', 'x', 'o' }, '[f', function() treesitter_move.goto_previous_start('@function.outer', 'textobjects') end, { desc = 'Previous function' })
vim.keymap.set({ "n", "x", "o" }, "[F", function() treesitter_move.goto_previous_end("@function.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "]F", function() treesitter_move.goto_next_end("@function.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "[c", function() treesitter_move.goto_previous_start("@class.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "]c", function() treesitter_move.goto_next_start("@class.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "[C", function() treesitter_move.goto_previous_end("@class.outer", "textobjects") end)
vim.keymap.set({ "n", "x", "o" }, "]C", function() treesitter_move.goto_next_end("@class.outer", "textobjects") end)

local treesitter_select = require_lazy('nvim-treesitter-textobjects.select')
vim.keymap.set({ "x", "o" }, "ac", function() treesitter_select.select_textobject("@class.outer", "textobjects") end, { desc = 'Around class' })
vim.keymap.set({ "x", "o" }, "ic", function() treesitter_select.select_textobject("@class.inner", "textobjects") end, { desc = 'Inside class' })
vim.keymap.set({ "x", "o" }, "as", function() treesitter_select.select_textobject("@local.scope", "locals") end, { desc = 'Around scope' })
vim.keymap.set({ 'x', 'o' }, 'af', function() treesitter_select.select_textobject('@function.outer', 'textobjects') end, { desc = 'Around function' })
vim.keymap.set({ 'x', 'o' }, 'if', function() treesitter_select.select_textobject('@function.inner', 'textobjects') end, { desc = 'Inside function' })
vim.keymap.set({ 'x', 'o' }, 'ia', function() treesitter_select.select_textobject('@parameter.inner', 'textobjects') end, { desc = 'Inside argument' })
vim.keymap.set({ 'x', 'o' }, 'aa', function() treesitter_select.select_textobject('@parameter.outer', 'textobjects') end, { desc = 'Around argument' })


-- find
local builtin = require_lazy('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Live grep' })
vim.keymap.set('n', '<leader>fw', builtin.grep_string, { desc = 'Grep word under cursor' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Buffers' })
vim.keymap.set('n', '<leader>fo', builtin.oldfiles, { desc = 'Recent files' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Help tags' })
vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Keymaps' })
vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, { desc = "Symbols in file" })
vim.keymap.set('n', '<leader>fS', builtin.lsp_dynamic_workspace_symbols, { desc = "Symbols in project" })
vim.keymap.set('n', '<leader>fr', builtin.lsp_references, { desc = "Show references" })
vim.keymap.set('n', '<leader>fc', builtin.lsp_incoming_calls, { desc = 'Who calls this' })
vim.keymap.set('n', '<leader>fC', builtin.lsp_outgoing_calls, { desc = 'What this calls' })
vim.keymap.set('n', '<leader>fi', builtin.lsp_implementations, { desc = 'Implementations / overrides' })
vim.keymap.set('n', '<leader>ft', function() vim.lsp.buf.typehierarchy('subtypes') end, { desc = 'Subtypes' })
vim.keymap.set('n', '<leader>fT', function() vim.lsp.buf.typehierarchy('supertypes') end, { desc = 'Supertypes' })
vim.keymap.set('n', '<leader>fl', builtin.resume, { desc = 'Resume last picker' })
vim.keymap.set('n', '<leader>fj', builtin.jumplist, { desc = 'Jumplist' })
vim.keymap.set('n', '<leader>/', builtin.current_buffer_fuzzy_find, { desc = 'Fuzzy find in file' })

-- debug
local dap = require_lazy('dap')
local dap_view = require_lazy('dap-view')
vim.keymap.set('n', '<F5>', function() dap.continue() end, { desc = "Debug: Start/Continue" })
vim.keymap.set('n', '<leader>dc', function() dap.continue() end, { desc = "Debug: Start/Continue" })
vim.keymap.set('n', '<leader>dl', function() dap.run_last() end, { desc = "Debug: Run last" })

vim.keymap.set('n', '<F10>', function() dap.step_over() end, { desc = "Debug: Step Over" })
vim.keymap.set('n', '<leader>do', function() dap.step_over() end, { desc = "Debug: Step Over" })

vim.keymap.set('n', '<F11>', function() dap.step_into() end, { desc = "Debug: Step Into" })
vim.keymap.set('n', '<leader>di', function() dap.step_into() end, { desc = "Debug: Step Into" })

vim.keymap.set('n', '<F12>', function() dap.step_out() end, { desc = "Debug: Step Out" })
vim.keymap.set('n', '<leader>dO', function() dap.step_out() end, { desc = "Debug: Step Out" })

vim.keymap.set('n', '<leader>dC', function() dap.run_to_cursor() end, { desc = "Debug: Run to cursor" })

vim.keymap.set('n', '<leader>db', function() dap.toggle_breakpoint() end, { desc = "Debug: Toggle Breakpoint" })
vim.keymap.set('n', '<leader>dB', function() dap.set_breakpoint(vim.fn.input('Condition: ')) end, { desc = "Conditional breakpoint" })

vim.keymap.set('n', '<leader>dw', function() dap_view.add_expr() end, { desc = "Watch expression under cursor" })

vim.keymap.set('n', '<leader>dq', function() dap.terminate() end, { desc = "Debug: Terminate" })
vim.keymap.set('n', '<leader>dv', function() dap_view.toggle(true) end, { desc = "Toggle DapView" })

vim.keymap.set("n", "<leader>du", function() dap.up() end, { desc = "Go Up Call Stack (Older Frame)" })
vim.keymap.set("n", "<leader>dd", function() dap.down() end, { desc = "Go Down Call Stack (Newer Frame)" })

-- run (overseer)
local overseer = require_lazy('overseer')
vim.keymap.set('n', '<leader>rr', '<cmd>OverseerRun<CR>', { desc = 'Run task' })
vim.keymap.set('n', '<leader>rb', function() overseer.run_task({ tags = { 'BUILD' } }) end, { desc = 'Run build task' })
vim.keymap.set('n', '<leader>rt', function() overseer.toggle() end, { desc = 'Toggle task list' })
vim.keymap.set('n', '<leader>rl', function()
    local tasks = overseer.list_tasks({
        status = { overseer.STATUS.SUCCESS, overseer.STATUS.FAILURE, overseer.STATUS.CANCELED },
        sort = require('overseer.task_list').sort_finished_recently,
    })
    if vim.tbl_isempty(tasks) then
        vim.notify('No tasks found', vim.log.levels.WARN)
    else
        overseer.run_action(tasks[1], 'restart')
    end
end, { desc = 'Restart last task' })

-- Oil
vim.keymap.set('n', '<leader>-', function() require('oil').open() end, { desc = 'Open parent directory' })

-- code actions (rest are built-in grn gra gri grt gO K ]d [d <C-w>d)
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })
vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { desc = 'Go to declaration' })

-- git
local gs = require_lazy('gitsigns')
vim.keymap.set('n', ']h', function() gs.nav_hunk('next') end, { desc = 'Next git change' })
vim.keymap.set('n', '[h', function() gs.nav_hunk('prev') end, { desc = 'Previous git change' })
vim.keymap.set('n', '<leader>gp', gs.preview_hunk, { desc = 'Preview change' })
vim.keymap.set('n', '<leader>gs', gs.stage_hunk, { desc = 'Stage change' })
vim.keymap.set('v', '<leader>gs', function() gs.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, { desc = 'Stage selected lines' })
vim.keymap.set('n', '<leader>gr', gs.reset_hunk, { desc = 'Undo change' })
vim.keymap.set('v', '<leader>gr', function() gs.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end, { desc = 'Undo selected lines' })
vim.keymap.set('n', '<leader>gS', gs.stage_buffer, { desc = 'Stage file' })
vim.keymap.set('n', '<leader>gR', gs.reset_buffer, { desc = 'Undo all changes in file' })
vim.keymap.set('n', '<leader>gb', function() gs.blame_line({ full = true }) end, { desc = 'Blame line' })
vim.keymap.set('n', '<leader>gB', gs.blame, { desc = 'Blame file' })
vim.keymap.set('n', '<leader>gd', gs.diffthis, { desc = 'Diff file' })
vim.keymap.set({ 'o', 'x' }, 'ih', gs.select_hunk, { desc = 'Inside git change' })

-- diagnostics
vim.keymap.set('n', '<leader>xd', function()
        vim.diagnostic.config({ virtual_text = not vim.diagnostic.config().virtual_text })
    end,
    { desc = 'Toggle inline diagnostics' }
)

-- toggle
vim.keymap.set('n', '<leader>tz', function() require('zen-mode').toggle() end, {desc = 'Zen mode'})
vim.keymap.set('n', '<leader>tc', function() require('copilot.suggestion').toggle_auto_trigger() end, {desc = 'Copilot auto-suggest'})
vim.keymap.set('n', '<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end, { desc = 'Inlay hints' })

-- c++ switch header and source
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client or client.name ~= 'clangd' then return end
        vim.keymap.set('n', 'gh', function()
          client:request('textDocument/switchSourceHeader', vim.lsp.util.make_text_document_params(0), function(err, uri)
            if not err and uri then vim.cmd.edit(vim.uri_to_fname(uri)) end
          end, 0)
        end, { desc = 'Switch header/source' })
    end
})



--vim.keymap.set('n', 'gh', function()
--  local clangd = vim.lsp.get_clients({ bufnr = 0, name = 'clangd' })[1]
--  if not clangd then return end
--  clangd:request('textDocument/switchSourceHeader', vim.lsp.util.make_text_document_params(0), function(err, uri)
--    if not err and uri then vim.cmd.edit(vim.uri_to_fname(uri)) end
--  end, 0)
--end, { desc = 'Switch header/source' })

-- commenting
vim.keymap.set("n", "gco", "o<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Add comment below" })
vim.keymap.set("n", "gcO", "O<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Add comment above" })

-- copilot
local copilot_panel = require_lazy('copilot.panel')
vim.keymap.set('n', '<leader>ap', function() 
    if copilot_panel.is_open() then
        copilot_panel.close()
    else
        copilot_panel.open()
    end
end, { desc = 'Open Copilot panel' })

