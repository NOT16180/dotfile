-- Configuration rustaceanvim (DOIT être avant le chargement des plugins)
vim.g.rustaceanvim = {
    server = {
        cmd = { "/home/not/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/rust-analyzer" },
        settings = {
            ["rust-analyzer"] = {
                assist = {
                    importGranularity = "module",
                    importPrefix = "by_self",
                },
                cargo = {
                    loadOutDirsFromCheck = true,
                },
                procMacro = {
                    enable = true,
                },
                checkOnSave = {
                    command = "clippy",
                },
            },
        },
    },
}

-- Options de base
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false
vim.opt.softtabstop = 4
vim.opt.scrolloff = 8
vim.opt.showbreak = "↪ "
vim.opt.listchars = { tab = "→ ", trail = "·" }

-- Correcteur orthographique
vim.o.spell = true
vim.o.spelllang = "fr,en"

-- Indenter/désindenter en mode visuel
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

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
        vim.fn.mkdir(path, "p")
    end
end
ensure_dir(nvim_data .. "/swap")
ensure_dir(nvim_data .. "/undo")

vim.api.nvim_create_autocmd("SwapExists", {
    callback = function()
        vim.v.swapchoice = "o"
        vim.notify(
            "Fichier de swap détecté. Ouverture en lecture seule.\n"
                .. "Utilisez :recover pour récupérer ou :e! pour forcer l'édition.",
            vim.log.levels.WARN
        )
    end,
})

vim.api.nvim_create_user_command("CleanSwap", function()
    local swap_dir = nvim_data .. "/swap"
    local files = vim.fn.glob(swap_dir .. "/*", false, true)
    if #files == 0 then
        vim.notify("Aucun fichier de swap à nettoyer.", vim.log.levels.INFO)
        return
    end
    for _, file in ipairs(files) do
        vim.fn.delete(file)
    end
    vim.notify(string.format("Nettoyé %d fichier(s) de swap.", #files), vim.log.levels.INFO)
end, { desc = "Nettoie tous les anciens fichiers de swap" })

vim.keymap.set("n", "<leader>sr", ":recover<CR>", { desc = "Récupérer depuis le fichier de swap" })

-- Diagnostics
vim.diagnostic.config({
    virtual_text = false, -- désactivé par défaut, toggle avec <leader>dt
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        focusable = false,
        style = "minimal",
        border = "rounded",
        source = true, -- "always" est déprécié depuis Neovim 0.10, true = toujours afficher
        header = "",
        prefix = "",
    },
})

-- goto_next/prev sont dépréciés depuis 0.10, utiliser go() à la place
vim.keymap.set("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
end, { desc = "Erreur suivante" })
vim.keymap.set("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
end, { desc = "Erreur précédente" })
vim.keymap.set("n", "<leader>dt", function()
    local cfg = vim.diagnostic.config()
    -- cfg.virtual_text peut être nil (= false), on cast en bool
    local currently_on = cfg.virtual_text ~= nil and cfg.virtual_text ~= false
    vim.diagnostic.config({ virtual_text = not currently_on })
    vim.notify(currently_on and "Diagnostics inline désactivés" or "Diagnostics inline activés")
end, { desc = "Basculer diagnostics inline" })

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
require("config.lazy")
