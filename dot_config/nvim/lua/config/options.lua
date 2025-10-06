local opt = vim.opt

-- tab config
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

opt.number = true
-- opt.signcolumn = "number"
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.termguicolors = true
opt.showcmd = true
opt.showcmdloc = 'statusline'

opt.ignorecase = true       -- ignore case when searching
opt.smartcase = true        -- if you include mixed case in your search, assumes you want case-sensitive
opt.splitright = true
opt.splitbelow = true

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

-- clipboard
opt.clipboard:append('unnamedplus') -- use system clipboard as default register
