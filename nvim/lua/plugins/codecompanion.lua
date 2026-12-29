return {
    {
        "olimorris/codecompanion.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
        },
        keys = {
            { "<leader>ac", "<cmd>CodeCompanionChat<cr>", desc = "CodeCompanion Chat" },
            { "<leader>aA", "<cmd>CodeCompanionActions<cr>", desc = "CodeCompanion Actions", mode = { "n", "v" } },
            { "<leader>ae", "<cmd>CodeCompanion /explain<cr>", desc = "Explain code", mode = "v" },
        },
        opts = {
            adapters = {
                http = {
                    ollama = function()
                        return require("codecompanion.adapters").extend("ollama", {
                            schema = {
                                model = {
                                    default = "qwen3-coder:480b-cloud",
                                },
                            },
                        })
                    end,
                },
            },
            interactions = {
                chat = { adapter = "ollama" },
                inline = { adapter = "ollama" },
            },
            display = {
                chat = {
                    window = {
                        layout = "vertical",
                        width = 0.35,
                    },
                },
            },
        },
    },
}
