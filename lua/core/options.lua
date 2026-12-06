-- set leader key, this is configured here instead of binds because this is loaded first
vim.api.nvim_set_keymap('n', '<Space>', '<Nop>', { silent = true })
vim.g.mapleader = ' '

-- disable folding
vim.opt.foldenable = false
vim.opt.foldmethod = 'manual'
vim.opt.foldlevelstart = 99

-- line numbers default
vim.wo.number = true
vim.o.relativenumber = true

-- copy paste between vim and everything else
vim.o.clipboard = 'unnamedplus'

-- enable mouse
vim.o.mouse = 'a'

-- use spaces
vim.o.expandtab = true
-- number of spaces
vim.o.shiftwidth = 4
-- use the value of shiftwidth
vim.o.softtabstop = -1
-- always use shiftwidth
vim.o.smarttab = true

-- enable break indent
vim.o.breakindent = true

-- save undo history
vim.o.undofile = true
vim.o.undolevels = 10000

-- disable highlight on search
vim.o.hlsearch = false

-- case insensitive search
vim.o.ignorecase = true
vim.o.smartcase = true

-- hide status, since status line shows it
vim.o.showmode = false

-- keep signcolumn on
vim.wo.signcolumn = 'yes'

-- show replacement in split window
vim.o.icm = 'split'

-- setup some diagnostic icons
vim.fn.sign_define('DiagnosticSignError',
    { text = '', hl = 'DiagnosticSignError', texthl = 'DiagnosticSignError', culhl = 'DiagnosticSignErrorLine' })
vim.fn.sign_define('DiagnosticSignWarn',
    { text = '', hl = 'DiagnosticSignWarn', texthl = 'DiagnosticSignWarn', culhl = 'DiagnosticSignWarnLine' })
vim.fn.sign_define('DiagnosticSignInfo',
    { text = '', hl = 'DiagnosticSignInfo', texthl = 'DiagnosticSignInfo', culhl = 'DiagnosticSignInfoLine' })
vim.fn.sign_define('DiagnosticSignHint',
    { text = '', hl = 'DiagnosticSignHint', texthl = 'DiagnosticSignHint', culhl = 'DiagnosticSignHintLine' })

-- Time in milliseconds of inactivity before calling CursorHold or writing to swap.
vim.o.updatetime = 4000

-- decrease timeoutlen
vim.o.timeoutlen = 500

vim.o.termguicolors = true

-- so that `` is visible in markdown files
vim.o.conceallevel = 0

-- Enable highlighting of the current line
vim.o.cursorline = true

-- always keep 10 lines between cursor and top/bottom
vim.o.scrolloff = 10

-- opt.smoothscroll = true

-- open splits to the right and bottom
vim.o.splitright = true
vim.o.splitbelow = true

-- listchars
vim.o.list = true
vim.opt.listchars = {
    eol = '↲',
    tab = '▏ ',
    trail = '·',
    extends = '»',
    precedes = '«',
}

vim.o.winborder = 'rounded'

vim.o.inccommand = 'split'

-- filetypes
vim.filetype.add {
    pattern = {
        ['.*/playbooks/.*%.ya?ml'] = 'yaml.ansible',
        ['.*/roles/.*/tasks/.*%.ya?ml'] = 'yaml.ansible',
        ['.*/roles/.*/handlers/.*%.ya?ml'] = 'yaml.ansible',
    },
}

vim.wo.colorcolumn = '80'

vim.diagnostic.config {
    virtual_text = { current_line = true },
    severity_sort = true,
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float {
                bufnr = bufnr,
                scope = 'cursor',
                focus = true,
            }
        end,
    },
}

vim.g.markdown_fenced_languages = {
    'ts=typescript',
}

vim.g.netrw_banner = 0

-- allows setting project specific settings
vim.o.exrc = true

-- enable experimental UI
require('vim._core.ui2').enable()

vim.opt.iskeyword:append('-')

-- highlight on yank
vim.api.nvim_create_autocmd('TextYankPost', {
    callback = function()
        vim.hl.hl_op { timeout = 200 }
    end,
})
