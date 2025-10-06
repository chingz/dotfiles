return {
    {
        'stevearc/conform.nvim',
        opts = {
            formatters_by_ft = {
                javascript = { 'prettier' },
                typescript = { 'prettier' },
                css = { 'prettier' },
                json = { 'prettier' },
                yaml = { 'prettier' },
                lua = { 'stylua' },
            },
        },
        config = function(_, opts)
            local conform = require('conform')
            vim.keymap.set({ 'n', 'v' }, '<leader>mp', function()
                conform.format({})
            end)
            conform.setup(opts)
        end,
    },
}
