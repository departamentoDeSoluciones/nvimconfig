-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- 1. Sombreados para la interfaz (Paleta Mayhem)
    vim.cmd("hi CursorLine guibg=#252325") -- Gris plomizo para la línea actual
    vim.cmd("hi Visual guibg=#403040") -- Tinte magenta oscuro al seleccionar texto

    -- 2. Modificadores tipográficos para el código
    vim.cmd("hi @comment gui=italic")
    vim.cmd("hi @keyword gui=italic")
    vim.cmd("hi @conditional gui=italic") -- Para los if/else
    vim.cmd("hi @function gui=bold")

    -- Inyección directa para aislar propiedades CSS de Base16
    vim.cmd("hi cssCustomProp guifg=#D292B2 gui=italic")
  end,
})

-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
