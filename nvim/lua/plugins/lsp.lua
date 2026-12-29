return {
    -- Configuration LSP via LazyVim (qui gère automatiquement mason-lspconfig)
    {
        "neovim/nvim-lspconfig",
        opts = function(_, opts)
            -- Diagnostics (virtual_text désactivé par défaut, toggle avec <leader>uv)
            opts.diagnostics = vim.tbl_deep_extend("force", opts.diagnostics or {}, {
                virtual_text = false,
                signs = true,
                underline = true,
                update_in_insert = false,
                severity_sort = true,
                float = {
                    focusable = false,
                    style = "minimal",
                    border = "rounded",
                    source = true,
                    header = "",
                    prefix = "",
                },
            })

            opts.servers = opts.servers or {}

            -- Serveurs additionnels non couverts par les extras LazyVim
            for _, server in ipairs({
                "html",
                "cssls",
                "bashls",
            }) do
                opts.servers[server] = opts.servers[server] or {}
            end

            -- ocamllsp est géré via opam (évite l'échec Mason sur ocaml-lsp-server.1.27.0)
            opts.servers.ocamllsp = vim.tbl_deep_extend("force", opts.servers.ocamllsp or {}, {
                mason = false,
            })

            -- Inlay hints pour TypeScript/JavaScript via vtsls (serveur utilisé par l'extra lang.typescript)
            opts.servers.vtsls = vim.tbl_deep_extend("force", opts.servers.vtsls or {}, {
                settings = {
                    typescript = {
                        inlayHints = {
                            parameterNames = { enabled = "all" },
                            functionLikeReturnTypes = { enabled = true },
                        },
                    },
                    javascript = {
                        inlayHints = {
                            parameterNames = { enabled = "all" },
                            functionLikeReturnTypes = { enabled = true },
                        },
                    },
                },
            })

            return opts
        end,
    },

    -- Extension des paramètres Java (démarré et géré par l'extra lazyvim.plugins.extras.lang.java)
    {
        "mfussenegger/nvim-jdtls",
        opts = function(_, opts)
            opts.settings = vim.tbl_deep_extend("force", opts.settings or {}, {
                java = {
                    eclipse = { downloadSources = true },
                    configuration = { updateBuildConfiguration = "interactive" },
                    maven = { downloadSources = true },
                    implementationsCodeLens = { enabled = true },
                    referencesCodeLens = { enabled = true },
                    references = { includeDecompiledSources = true },
                    format = { enabled = true },
                    signatureHelp = { enabled = true },
                    completion = {
                        favoriteStaticMembers = {
                            "org.hamcrest.MatcherAssert.assertThat",
                            "org.hamcrest.Matchers.*",
                            "org.hamcrest.CoreMatchers.*",
                            "org.junit.jupiter.api.Assertions.*",
                            "java.util.Objects.requireNonNull",
                            "java.util.Objects.requireNonNullElse",
                            "org.mockito.Mockito.*",
                        },
                    },
                    contentProvider = { preferred = "fernflower" },
                    sources = {
                        organizeImports = {
                            starThreshold = 9999,
                            staticStarThreshold = 9999,
                        },
                    },
                    codeGeneration = {
                        toString = {
                            template = "${object.className}{${member.name()}=${member.value}, ${otherMembers}}",
                        },
                        useBlocks = true,
                    },
                },
            })
            return opts
        end,
    },

    -- Extension de rustaceanvim (géré par l'extra lazyvim.plugins.extras.lang.rust)
    {
        "mrcjkb/rustaceanvim",
        opts = {
            server = {
                default_settings = {
                    ["rust-analyzer"] = {
                        assist = {
                            importGranularity = "module",
                            importPrefix = "by_self",
                        },
                        check = {
                            command = "clippy",
                        },
                    },
                },
            },
        },
    },

    -- Treesitter : étend simplement ensure_installed (LazyVim gère la branche main)
    {
        "nvim-treesitter/nvim-treesitter",
        opts = {
            ensure_installed = {
                "c",
                "cpp",
                "ocaml",
                "html",
                "css",
                "java",
                "javascript",
                "typescript",
                "tsx",
                "json",
                "rust",
                "python",
                "lua",
                "vim",
                "vimdoc",
                "query",
                "markdown",
                "markdown_inline",
                "yaml",
                "bash",
                "php",
            },
        },
    },

    -- Python venv : conserve le raccourci ,v en plus de la config de l'extra lang.python
    {
        "linux-cultist/venv-selector.nvim",
        keys = {
            { ",v", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv", ft = "python" },
        },
    },

    { "Vimjas/vim-python-pep8-indent", ft = "python" },
}
