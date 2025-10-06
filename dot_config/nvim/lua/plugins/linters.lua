return {
    {
        'mfussenegger/nvim-lint',
        event = { 'BufWritePost', 'BufReadPost', 'InsertLeave' },
        opts = {
            linters_by_ft = {
                lua = { 'luacheck' },
            },
        },
        config = function(_, opts)
            local lint = require('lint')
            lint.linters_by_ft = opts.linters_by_ft

            local list_group = vim.api.nvim_create_augroup('list', { clear = true })
            vim.api.nvim_create_autocmd({ 'BufWritePost', 'BufReadPost', 'InsertLeave' }, {
                group = lint_group,
                callback = function()
                    lint.try_lint()
                end,
            })


            vim.keymap.set('n', '<leader>ml', function()
                lint.try_lint('luacheck')
            end)
        end,
    },
}
