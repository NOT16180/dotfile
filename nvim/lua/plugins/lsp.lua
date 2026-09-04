return {
    -- Workaround versions mason (garde uniquement ici, supprime mason-workaround.lua)
    { "mason-org/mason.nvim", version = "1.11.0" },
    {
        "mason-org/mason-lspconfig.nvim",
        version = "1.32.0",
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            ensure_installed = {
                "clangd", -- C/C++
                "ocamllsp", -- OCaml
                "html", -- HTML
                "cssls", -- CSS
                "jdtls", -- Java
                "ts_ls", -- JS/TS (déjà géré par lazyvim.extras.lang.typescript mais on s'assure qu'il est installé)
                "eslint", -- Linting JS/TS
                "pyright", -- Python
                "bashls", -- Bash
                "marksman", -- Markdown
                "yamlls", -- YAML
                "jsonls", -- JSON
                -- "intelephense", -- PHP
                -- lua_ls intentionnellement absent : LazyVim le gère
            },
        },
    },

    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "mfussenegger/nvim-jdtls",
        },
        config = function()
            local lspconfig = require("lspconfig")

            local function get_capabilities()
                local capabilities = vim.lsp.protocol.make_client_capabilities()
                local has_blink, blink = pcall(require, "blink.cmp")
                if has_blink then
                    capabilities = blink.get_lsp_capabilities(capabilities)
                end
                return capabilities
            end

            local on_attach = function(client, bufnr)
                -- conform.nvim gère le formatage
                client.server_capabilities.documentFormattingProvider = false
            end

            -- Serveurs avec config par défaut
            local simple_servers = {
                "clangd",
                "ocamllsp",
                "html",
                "cssls",
                "pyright",
                "bashls",
                "marksman",
                "yamlls",
            }
            for _, server in ipairs(simple_servers) do
                lspconfig[server].setup({
                    on_attach = on_attach,
                    capabilities = get_capabilities(),
                })
            end

            -- ts_ls — LazyVim extras.lang.typescript le setup, on surcharge juste les inlay hints
            lspconfig.ts_ls.setup({
                on_attach = on_attach,
                capabilities = get_capabilities(),
                settings = {
                    typescript = {
                        inlayHints = {
                            includeInlayParameterNameHints = "all",
                            includeInlayFunctionParameterTypeHints = true,
                        },
                    },
                    javascript = {
                        inlayHints = {
                            includeInlayParameterNameHints = "all",
                            includeInlayFunctionParameterTypeHints = true,
                        },
                    },
                },
            })

            -- eslint avec auto-fix on save
            lspconfig.eslint.setup({
                on_attach = function(client, bufnr)
                    on_attach(client, bufnr)
                    vim.api.nvim_create_autocmd("BufWritePre", {
                        buffer = bufnr,
                        command = "EslintFixAll",
                    })
                end,
                capabilities = get_capabilities(),
            })


            -- jsonls — LazyVim extras.lang.json le gère, pas besoin de setup ici
            -- (si tu veux le surcharger, décommente :)
            -- lspconfig.jsonls.setup({ on_attach = on_attach, capabilities = get_capabilities() })


            -- Java avec nvim-jdtls
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "java",
                callback = function()
                    local jdtls = require("jdtls")
                    local home = os.getenv("HOME")
                    local jdtls_path = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
                    local workspace_path = home
                        .. "/.local/share/eclipse/"
                        .. vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")

                    local config_os = "config_linux"
                    if vim.fn.has("mac") == 1 then
                        config_os = "config_mac"
                    elseif vim.fn.has("win32") == 1 then
                        config_os = "config_win"
                    end

                    jdtls.start_or_attach({
                        cmd = {
                            "java",
                            "-Declipse.application=org.eclipse.jdt.ls.core.id1",
                            "-Dosgi.bundles.defaultStartLevel=4",
                            "-Declipse.product=org.eclipse.jdt.ls.core.product",
                            "-Dlog.protocol=true",
                            "-Dlog.level=ALL",
                            "-Xmx1g",
                            "--add-modules=ALL-SYSTEM",
                            "--add-opens",
                            "java.base/java.util=ALL-UNNAMED",
                            "--add-opens",
                            "java.base/java.lang=ALL-UNNAMED",
                            "-jar",
                            vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar"),
                            "-configuration",
                            jdtls_path .. "/" .. config_os,
                            "-data",
                            workspace_path,
                        },
                        root_dir = require("jdtls.setup").find_root({
                            ".git",
                            "mvnw",
                            "gradlew",
                            "pom.xml",
                            "build.gradle",
                        }),
                        settings = {
                            java = {
                                eclipse = { downloadSources = true },
                                configuration = { updateBuildConfiguration = "interactive" },
                                maven = { downloadSources = true },
                                implementationsCodeLens = { enabled = true },
                                referencesCodeLens = { enabled = true },
                                references = { includeDecompiledSources = true },
                                format = { enabled = true },
                            },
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
                            extendedClientCapabilities = jdtls.extendedClientCapabilities,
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
                        capabilities = get_capabilities(),
                        on_attach = on_attach,
                        init_options = { bundles = {} },
                    })
                end,
            })
        end,
    },

    { "mfussenegger/nvim-jdtls", ft = "java" },

    -- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
        main = "nvim-treesitter.configs",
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
            sync_install = false,
            auto_install = true,
            highlight = {
                enable = true,
                additional_vim_regex_highlighting = false,
            },
            indent = { enable = true },
            incremental_selection = {
                enable = true,
                keymaps = {
                    init_selection = "<CR>",
                    node_incremental = "<CR>",
                    scope_incremental = false,
                    node_decremental = "<BS>",
                },
            },
            textobjects = {
                select = {
                    enable = true,
                    lookahead = true,
                    keymaps = {
                        ["af"] = "@function.outer",
                        ["if"] = "@function.inner",
                        ["ac"] = "@class.outer",
                        ["ic"] = "@class.inner",
                        ["aa"] = "@parameter.outer",
                        ["ia"] = "@parameter.inner",
                    },
                },
                move = {
                    enable = true,
                    set_jumps = true,
                    goto_next_start = { ["]m"] = "@function.outer", ["]]"] = "@class.outer" },
                    goto_next_end = { ["]M"] = "@function.outer", ["]["] = "@class.outer" },
                    goto_previous_start = { ["[m"] = "@function.outer", ["[["] = "@class.outer" },
                    goto_previous_end = { ["[M"] = "@function.outer", ["[]"] = "@class.outer" },
                },
            },
        },
    },

    -- Python venv
    {
        "linux-cultist/venv-selector.nvim",
        dependencies = {
            "neovim/nvim-lspconfig",
            "mfussenegger/nvim-dap",
            "mfussenegger/nvim-dap-python",
            {
                "nvim-telescope/telescope.nvim",
                branch = "0.1.x",
                dependencies = { "nvim-lua/plenary.nvim" },
            },
        },
        lazy = false,
        config = function()
            require("venv-selector").setup({})
        end,
        keys = { { ",v", "<cmd>VenvSelect<cr>" } },
    },

    -- Python debugging
    {
        "mfussenegger/nvim-dap-python",
        ft = "python",
        dependencies = { "mfussenegger/nvim-dap", "rcarriga/nvim-dap-ui" },
        config = function()
            require("dap-python").setup("~/.local/share/nvim/mason/packages/debugpy/venv/bin/python")
        end,
    },

    { "Vimjas/vim-python-pep8-indent", ft = "python" },
}
