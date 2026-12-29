-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("SwapExists", {
    group = vim.api.nvim_create_augroup("user_swap_exists", { clear = true }),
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
    local swap_dir = vim.fn.stdpath("data") .. "/swap"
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
