-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

local function cmd(command)
    return '<cmd>' .. command .. '<cr>'
end

local function map(mode, lhs, rhs, desc, opts)
    opts = opts or { silent = true }
    opts.desc = desc

    vim.keymap.set(mode, lhs, rhs, opts)
end

-- Allow saving of files as sudo when I forgot to start nvim using sudo
-- map('c', 'w!!', 'w !sudo tee > /dev/null %')

-- Telescope
map('n', '<leader>ff', cmd('Telescope find_files'), 'Find file')
map('n', '<leader>fg', cmd('Telescope live_grep'), 'Find file grep')
map('n', '<leader>fb', cmd('Telescope buffers'), 'Find buffers')
map('n', '<leader>fc', cmd('Telescope grep_string'), 'Find string under the cursor')
map('n', '<leader>fdr', cmd('Telescope lsp_references'), 'Find LSP references')
map('n', '<leader>fdi', cmd('Telescope lsp_implementations'), 'Find LSP implementations')
map('n', '<leader>fdd', cmd('Telescope lsp_definitions'), 'Find LSP definitions')
map('n', '<leader>fdd', cmd('Telescope lsp_definitions'), 'Find LSP definitions')
-- map('n', '<leader>fgb', cmd('Telescope git_branches'), 'Checkout git branch')

map('n', '<leader>sh', function() vim.lsp.buf.signature_help() end, 'signature help')
map('n', '<leader>r', vim.lsp.buf.rename, 'LSP Rename')
map('n', '<leader>c', vim.lsp.buf.code_action, 'LSP Code Actions')

map('i', 'jj', '<ESC>', 'Exit insert mode with jj')
map('n', '<C-`>', cmd('ToggleTerm'), "Open terminal")
map('t', '<C-`>', cmd('ToggleTerm'), "Open terminal")

-- Bufferline
map('n', '<C-Tab>', cmd('BufferLineCycleNext'))
map('n', '<CS-Tab>', cmd('BufferLineCyclePrev'))

-- map('', '<Up>', '<Nop>')
-- map('', '<Down>', '<Nop>')
-- map('', '<Right>', '<Nop>')
-- map('', '<Left>', '<Nop>')
