-- ~/.config/nvim/lua/plugins/none-ls.lua
return {
    "nvimtools/none-ls.nvim",
    opts = function(_, opts)
        local null_ls = require("null-ls")
        -- Retire phpcsfixer de none-ls, conform s'en charge
        opts.sources = vim.tbl_filter(function(source)
            return source.name ~= "phpcsfixer"
        end, opts.sources or {})
        return opts
    end,
}
