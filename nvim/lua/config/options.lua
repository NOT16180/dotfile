-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Règle d'indentation cohérente avec les formatters configurés
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- Options d'affichage et de confort
vim.opt.scrolloff = 8
vim.opt.showbreak = "↪ "
vim.opt.listchars = { tab = "→ ", trail = "·" }

-- Correcteur orthographique
vim.opt.spell = true
vim.opt.spelllang = { "fr", "en" }

-- Fichiers de swap/undo centralisés
local nvim_data = vim.fn.stdpath("data")
vim.opt.directory = nvim_data .. "/swap//"
vim.opt.undodir = nvim_data .. "/undo//"
vim.opt.undofile = true
vim.opt.swapfile = true
vim.opt.backup = false
vim.opt.writebackup = false

local function ensure_dir(path)
    if vim.fn.isdirectory(path) == 0 then
        pcall(vim.fn.mkdir, path, "p")
    end
end
ensure_dir(nvim_data .. "/swap")
ensure_dir(nvim_data .. "/undo")

-- Détection filetypes Yacc/Lex
vim.filetype.add({
    extension = {
        l = "lex",
        y = "yacc",
        lex = "lex",
        flex = "lex",
        yacc = "yacc",
        bison = "yacc",
    },
})
