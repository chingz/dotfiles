return {
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        priority = 1000,
        lazy = false,
        opts = {
            integrations = {
                -- blink = true,
                notifier = true,
                notify = true,
                noice = true,
            },
        },
        config = function(_, opts)
            require('catppuccin').setup(opts)
            vim.cmd([[colorscheme catppuccin]])
        end,
    },
}
