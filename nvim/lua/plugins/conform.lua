return {
    {
        "stevearc/conform.nvim",
        opts = function(_, opts)
            opts.formatters_by_ft = vim.tbl_deep_extend("force", opts.formatters_by_ft or {}, {
                python = { "isort", "black" },
                javascript = { "prettier" },
                javascriptreact = { "prettier" },
                typescript = { "prettier" },
                typescriptreact = { "prettier" },
                html = { "prettier" },
                css = { "prettier" },
                json = { "prettier" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                lua = { "stylua" },
                sh = { "shfmt" },
                bash = { "shfmt" },
                c = { "clang-format" },
                cpp = { "clang-format" },
                java = { "google-java-format" },
                ocaml = { "ocamlformat" },
                php = { "php_cs_fixer" },
                yacc = {},
                lex = {},
            })
            opts.formatters = vim.tbl_deep_extend("force", opts.formatters or {}, {
                prettier = {
                    prepend_args = { "--tab-width", "4", "--use-tabs", "false" },
                },
                stylua = {
                    prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
                },
                ["clang-format"] = {
                    prepend_args = { "--style={IndentWidth: 4, UseTab: Never}" },
                },
                shfmt = {
                    prepend_args = { "-i", "4" },
                },
                ocamlformat = {
                    prepend_args = {
                        "--enable-outside-detected-project",
                        "--let-binding-indent=4",
                        "--function-indent=4",
                        "--cases-exp-indent=4",
                        "--module-indent=4",
                    },
                },
                php_cs_fixer = {
                    args = { "fix", "--config", os.getenv("HOME") .. "/.php-cs-fixer.dist.php", "$FILENAME" },
                },
            })
        end,
    },
}
