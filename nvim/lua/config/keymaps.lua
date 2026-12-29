-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Indenter/désindenter en mode visuel en gardant la sélection
vim.keymap.set("v", "<", "<gv", { desc = "Désindenter" })
vim.keymap.set("v", ">", ">gv", { desc = "Indenter" })

-- Récupération depuis le fichier de swap
vim.keymap.set("n", "<leader>fS", ":recover<CR>", { desc = "Récupérer depuis le fichier de swap" })

-- Navigation et toggle des diagnostics
vim.keymap.set("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
end, { desc = "Diagnostic suivant" })

vim.keymap.set("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
end, { desc = "Diagnostic précédent" })

vim.keymap.set("n", "<leader>uv", function()
    local cfg = vim.diagnostic.config()
    local currently_on = cfg.virtual_text ~= nil and cfg.virtual_text ~= false
    vim.diagnostic.config({ virtual_text = not currently_on })
    vim.notify(currently_on and "Diagnostics inline désactivés" or "Diagnostics inline activés")
end, { desc = "Basculer diagnostics inline" })
