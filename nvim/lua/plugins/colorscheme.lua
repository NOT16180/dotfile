local function read_gruvbox_mode()
    local path = vim.fn.expand("~/.config/gruvbox-mode")
    local ok, lines = pcall(vim.fn.readfile, path)
    if ok and lines[1] then
        local mode = vim.trim(lines[1])
        if mode == "light" or mode == "dark" then
            return mode
        end
    end
    return "dark"
end

local function gruvbox_overrides(mode)
    if mode == "light" then
        return {
            Normal = { bg = "#fbf1c7" },
            DiagnosticVirtualTextError = { fg = "#9d0006" },
            DiagnosticVirtualTextWarn = { fg = "#b57614" },
            DiagnosticVirtualTextInfo = { fg = "#076678" },
            DiagnosticVirtualTextHint = { fg = "#79740e" },
        }
    end
    return {
        Normal = { bg = "#282828" },
        DiagnosticVirtualTextError = { fg = "#fb4934" },
        DiagnosticVirtualTextWarn = { fg = "#fabd2f" },
        DiagnosticVirtualTextInfo = { fg = "#83a598" },
        DiagnosticVirtualTextHint = { fg = "#b8bb26" },
    }
end

local function apply_gruvbox_mode(mode)
    mode = mode or read_gruvbox_mode()
    vim.o.background = mode
    local ok, gruvbox = pcall(require, "gruvbox")
    if ok then
        gruvbox.setup({
            dim_inactive = false,
            transparent_mode = false,
            overrides = gruvbox_overrides(mode),
        })
        vim.cmd.colorscheme("gruvbox")
    end
end

_G.gruvbox_sync = apply_gruvbox_mode

vim.api.nvim_create_user_command("GruvboxSync", function(args)
    local mode = args.args ~= "" and args.args or nil
    apply_gruvbox_mode(mode)
end, { nargs = "?" })

return {
    {
        "ellisonleao/gruvbox.nvim",
        opts = function()
            local mode = read_gruvbox_mode()
            vim.o.background = mode
            return {
                dim_inactive = false,
                transparent_mode = false,
                overrides = gruvbox_overrides(mode),
            }
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "gruvbox",
        },
    },
}
