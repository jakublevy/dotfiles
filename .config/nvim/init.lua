-- map leaders
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

local opt = vim.opt

-- show absolute line numbers
vim.opt.number = true

-- show relative line numbers
opt.relativenumber = true

-- number of spaces tabs count for
opt.tabstop = 4

-- size of an indent
opt.shiftwidth = 4

-- use spaces instead of tabs
opt.expandtab = true

-- ignore case in searches
opt.ignorecase = true

-- do not ignore case if you type a capital letter
opt.smartcase = true

-- enable 24-bit RGB colors
opt.termguicolors = true

-- faster completion/update time
opt.updatetime = 250

-- scroll when 8 lines close
opt.scrolloff = 8

-- permanently show the space on the far left where markers appear
-- (the layout itself is drawn by snacks.statuscolumn, which gives git signs their own slot)
opt.signcolumn = 'yes'

-- open new vertical panels on the right instead on the left
opt.splitright = true

-- open new horizontal panels on the bottom instead on the top
opt.splitbelow = true

-- show temporary split window showing which lines will change
opt.inccommand = 'split'

-- persistent undo
opt.undofile = true

-- subtle highlight across the entire cusor line 
opt.cursorline = true

-- show borders on K hover
-- opt.winborder = 'rounded'

-- show tabs and trailing whitespaces
opt.list = true
opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- highligh on yank
vim.api.nvim_create_autocmd('TextYankPost', { callback = function() vim.hl.on_yank() end })

vim.diagnostic.config({
    -- error icon wins over a warning on the same line
    severity_sort = true,

    -- do not enable diagnostic by default
    underline = false,

    -- configure symbols
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = '󰅚', -- f015a
            [vim.diagnostic.severity.WARN]  = '󰀪', -- f002a
            [vim.diagnostic.severity.INFO]  = '󰋽', -- f02fd
            [vim.diagnostic.severity.HINT]  = '󰌶', -- f0336
        }
    }
})

-- folding with treesitter
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldlevel = 99

-- disable neovim legacy language bridges
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

-- put mason bin into PATH
vim.env.PATH = vim.fn.stdpath('data') .. '/mason/bin:' .. vim.env.PATH

-- lazy
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
   vim.fn.system({
     'git',
     'clone',
     '--filter=blob:none',
     'https://github.com/folke/lazy.nvim.git',
     '--branch=stable',
     lazypath,
   })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup('plugins', {
   git = {
      timeout = 1800, -- 30 minutes
   }
})

require('colors')
require('filetypes')
require('lsp')
require('definition-signs')
require('keymaps')
require('format')
