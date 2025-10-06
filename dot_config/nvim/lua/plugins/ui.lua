local lazy_status = require('lazy.status')
return {
    { 'lukas-reineke/indent-blankline.nvim', config = true, main = 'ibl' },

    { 'brenoprata10/nvim-highlight-colors', config = true },

    { 'vigoux/notifier.nvim', config = true },

    {
        'hedyhli/outline.nvim',
        lazy = true,
        cmd = { 'Outline', 'OutlineOpen' },
        keys = { -- Example mapping to toggle outline
            { '<leader>o', '<cmd>OutlineOpen<CR>', desc = 'Toggle outline' },
        },
        opts = {
            providers = {
                priority = { 'lsp', 'treesitter'}
            }
        },
        dependencies = {
            'epheien/outline-treesitter-provider.nvim'
        },
    },

    {
        'Bekaboo/dropbar.nvim',
        dependencies = {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make',
        },
        config = function()
            vim.ui.select = require('dropbar.utils.menu').select
            vim.keymap.set('n', '<leader>q', require('dropbar.api').pick, { desc = 'Dropbar menu' })
            require('dropbar').setup()
        end,
    },

    {
        'folke/noice.nvim',
        event = 'VeryLazy',
        opts = {
            -- add any options here
        },
        dependencies = {
            -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
            'MunifTanjim/nui.nvim',
            -- OPTIONAL:
            --   `nvim-notify` is only needed, if you want to use the notification view.
            --   If not available, we use `mini` as the fallback
            'rcarriga/nvim-notify',
        },
    },

    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        config = true,
        -- use opts = {} for passing setup options
        -- this is equivalent to setup({}) function
    },

    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        opts = {
            theme = 'cattpuccin',
            sections = {
                lualine_a = {
                    "lsp_status",
                    "mode",
                },
                lualine_c = {
                    { "buffers" },
                },
                lualine_x = {
                    { '%S' },
                    {
                        lazy_status.updates,
                        cond = lazy_status.has_updates,
                        color = { fg = '#ff9e64' },
                    },
                    { 'encoding' },
                    { 'fileformat' },
                    { 'filetype' },
                },
            },
        },
    },

    {
        'akinsho/toggleterm.nvim',
        config = true,
    },
    -- {
    --   "willothy/nvim-cokeline",
    --   dependencies = {
    --     "nvim-lua/plenary.nvim",        -- Required for v0.4.0+
    --     "nvim-tree/nvim-web-devicons", -- If you want devicons
    --     "stevearc/resession.nvim"       -- Optional, for persistent history
    --   },
    --   config = true
    -- },
    {
        'akinsho/bufferline.nvim',
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            'catppuccin/nvim',
        },
        config = function()
            local opts = {
                options = {
                    highlights = require('catppuccin.groups.integrations.bufferline').get(),
                    diagnostics = 'nvim_lsp',
                    themable = true,
                    separator_style = 'slope',
                    offsets = {
                        {
                            filetype = "neo-tree",
                            text = "File Explorer",
                            highlight = "Directory",
                            text_align = "center",
                            separator = true,
                        },
                    },
                },
            }
            local bufferline = require('bufferline')
            bufferline.setup(opts)

            local go_to = function(page)
                return function()
                    bufferline.go_to_buffer(page, true)
                end
            end

            vim.keymap.set('n', '<k0>', go_to(0), { desc = 'goto tab 0' })
            vim.keymap.set('n', '<k1>', go_to(1), { desc = 'goto tab 1' })
            vim.keymap.set('n', '<k2>', go_to(2), { desc = 'goto tab 2' })
            vim.keymap.set('n', '<k3>', go_to(3), { desc = 'goto tab 3' })
            vim.keymap.set('n', '<k4>', go_to(4), { desc = 'goto tab 4' })

            -- vim.keymap.set('n', '<leader>]', bufferline.unpin_and_close, { desc = 'Close Buffer'})
        end,
    },

    {
        'mawkler/modicator.nvim',

        opts = {
            show_warnings = false,
            highlights = {
                defaults = {
                    bold = true,
                },
            },
        },
    },

    {
        'nvim-neo-tree/neo-tree.nvim',

        dependencies = { 'nvim-lua/plenary.nvim', 'nvim-tree/nvim-web-devicons', 'MunifTanjim/nui.nvim' },
        keys = {
            { '<leader>b', ':Neotree toggle reveal<cr>', desc = 'Neotree toggle' },
        },
        opts = {
        },
    },

    {
        'nvim-telescope/telescope.nvim',

        dependencies = {
            'nvim-lua/plenary.nvim',
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },
        config = function()
            local telescope = require('telescope')
            local actions = require('telescope.actions')

            telescope.setup({
                defaults = {
                    path_display = { 'smart' },
                    file_ignore_patterns = {
                        "node_modules",
                    }
                },
            })

            telescope.load_extension('fzf')
        end,
    },

    {
        'folke/which-key.nvim',
        event = 'VeryLazy',
        -- keys = {
        --     {
        --         '<leader>?',
        --         function()
        --             require('which-key').show({ global = false })
        --         end,
        --         desc = 'Buffer Local Keymaps (which-key)'
        --     },
        -- },
    },

    {
        'folke/trouble.nvim',
        opts = {}, -- for default options, refer to the configuration section for custom setup.
        cmd = 'Trouble',
        keys = {
            {
                '<leader>xx',
                '<cmd>Trouble diagnostics toggle<cr>',
                desc = 'Diagnostics (Trouble)',
            },
            {
                '<leader>xX',
                '<cmd>Trouble diagnostics toggle filter.buf=0<cr>',
                desc = 'Buffer Diagnostics (Trouble)',
            },
            {
                '<leader>cs',
                '<cmd>Trouble symbols toggle focus=false<cr>',
                desc = 'Symbols (Trouble)',
            },
            {
                '<leader>cl',
                '<cmd>Trouble lsp toggle focus=false win.position=right<cr>',
                desc = 'LSP Definitions / references / ... (Trouble)',
            },
            {
                '<leader>xL',
                '<cmd>Trouble loclist toggle<cr>',
                desc = 'Location List (Trouble)',
            },
            {
                '<leader>xQ',
                '<cmd>Trouble qflist toggle<cr>',
                desc = 'Quickfix List (Trouble)',
            },
        },
    },
}
