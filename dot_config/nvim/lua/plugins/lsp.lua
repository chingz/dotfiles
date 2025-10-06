return {
    {
        'nvim-treesitter/nvim-treesitter',
        event = { 'BufReadPre', 'BufNewFile' },
        build = ':TSUpdate',
        opts = {
            ensure_installed = { 'go', 'typescript', 'javascript', 'rust', 'python', 'css', 'lua', 'json', 'yaml', 'graphql' },
            sync_install = false,
            auto_install = true,

            indent = { enable = true },
            highlight = {
                enable = true,
                additional_vim_regex_highlighting = false,
            },
            incremental_selection = {
                enable = true,
                keymaps = {
                    -- todo: not working
                    init_selection = '<C-S-up>',
                    node_incremental = '<C-S-up>',
                    scope_incremental = false,
                    node_decremental = '<bs>',
                },
            },
        },
        config = function(_, opts)
            require('nvim-treesitter.configs').setup(opts)
        end,
    },

    {
        'nvim-treesitter/nvim-treesitter-textobjects',
        dependencies = { 'nvim-treesitter' },
        config = function()
            local cfg = require('nvim-treesitter.configs')
            cfg.setup({
                textobjects = {
                    select = {
                        enable = true,
                        lookahead = true,

                        keymaps = {
                            ['af'] = '@function.outer',
                            ['if'] = '@function.inner',
                            ['ac'] = '@class.outer',
                        },

                        selection_modes = {
                            ['@parameter.outer'] = 'v', -- charwise
                            ['@function.outer'] = 'V', -- linewise
                            ['@class.outer'] = '<c-v>', -- blockwise
                        },

                        include_surrounding_whitespace = true,
                    },
                },
            })
        end,
    },

    {
        'WhoIsSethDaniel/mason-tool-installer.nvim',
        dependencies = 'williamboman/mason.nvim',
        opts = {
            ensure_installed = {
                -- lsps
                'ts_ls',
                'rust_analyzer',
                'graphql',
                -- 'ruff',
                'pylsp',
                -- formatters
                'prettier',
                'stylua',
                -- linters
                'luacheck',
            },
        },
    },

    {
        'williamboman/mason.nvim',
        config = true,
    },

    {
        'williamboman/mason-lspconfig.nvim',
        dependencies = 'williamboman/mason.nvim',
        opts = {
            ensure_installed = { 'cssls', 'gopls', 'lua_ls', 'rust_analyzer' },
            automatic_installation = true,
        },
    },

    {
        'neovim/nvim-lspconfig',

        dependencies = { 'williamboman/mason-lspconfig.nvim', 'hrsh7th/cmp-nvim-lsp' },

        config = function()
            local on_attach = function()
                -- vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
                -- vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, {})
                vim.keymap.set('n', 'gr', require('telescope.builtin').lsp_references, {})
            end

            require('lspconfig')['lua_ls'].setup({
                capabilities = require('cmp_nvim_lsp').default_capabilities(),
                on_attach = on_attach,
                settings = {
                    Lua = {
                        runtime = {
                            -- Tell the language server which version of Lua you're using
                            -- (most likely LuaJIT in the case of Neovim)
                            version = 'LuaJIT',
                        },
                        diagnostics = {
                            -- Get the language server to recognize the `vim` global
                            globals = {
                                'vim',
                                'require',
                            },
                        },
                        workspace = {
                            -- Make the server aware of Neovim runtime files
                            library = vim.api.nvim_get_runtime_file('', true),
                        },
                        -- Do not send telemetry data containing a randomized but unique identifier
                        telemetry = {
                            enable = false,
                        },
                    },
                },
            })

            -- require('mason-lspconfig').setup_handlers({
            --     function(server_name)
            --         require('lspconfig')[server_name].setup({
            --             capabilities = require('cmp_nvim_lsp').default_capabilities(),
            --             on_attach = on_attach,
            --         })
            --     end,
            -- })
        end,
    },

    {
        'antosha417/nvim-lsp-file-operations',
        event = 'LspAttach',
        dependencies = { 'nvim-lua/plenary.nvim', 'nvim-neo-tree/neo-tree.nvim' },
        config = true,
    },

    {
        'hrsh7th/nvim-cmp',
        dependencies = { 'hrsh7th/cmp-nvim-lsp', 'hrsh7th/cmp-buffer', 'hrsh7th/cmp-path', 'onsails/lspkind.nvim' },
        event = 'InsertEnter',
        opts = {
            completion = {
                completeopt = 'menu,menuone,preview,noselect',
            },
            sources = {
                { name = 'nvim_lsp' },
                { name = 'path' },
                { name = 'buffer' },
            },
        },
        config = function(_, opts)
            local cmp = require('cmp')
            opts.formatting = {
                format = require('lspkind').cmp_format(),
            }

            opts.mapping = {
                ['<C-j>'] = cmp.mapping.select_next_item(),
                ['<C-k>'] = cmp.mapping.select_prev_item(),
                ['<C-f>'] = cmp.mapping.scroll_docs(5),
                ['<C-b>'] = cmp.mapping.scroll_docs(-5),
                ['<CR>'] = cmp.mapping(cmp.mapping.confirm({ select = true }), { 'i', 'c' }),
            }

            cmp.setup(opts)
        end,
    },

    {
        'rcarriga/nvim-dap-ui',

        dependencies = { 'mfussenegger/nvim-dap', 'nvim-neotest/nvim-nio' },
    },
}
