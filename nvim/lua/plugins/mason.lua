return {
    {
        "mason-org/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            vim.list_extend(opts.ensure_installed, {
                "prettier",
                "isort",
                "black",
                "stylua",
                "shfmt",
                "clang-format",
                "google-java-format",
                "ocamlformat",
            })
        end,
    },
}
