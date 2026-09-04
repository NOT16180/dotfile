return {
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = function()
            require("gruvbox").setup({
                dim_inactive = false,
                transparent_mode = false,
                overrides = {
                    Normal = { bg = "#282828" },
                    DiagnosticVirtualTextError = { fg = "#fb4934" },
                    DiagnosticVirtualTextWarn = { fg = "#fabd2f" },
                    DiagnosticVirtualTextInfo = { fg = "#83a598" },
                    DiagnosticVirtualTextHint = { fg = "#b8bb26" },
                },
            })
            vim.cmd("colorscheme gruvbox")
        end,
    },
}
