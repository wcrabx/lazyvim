-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Auto-cd to file's directory
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = "*",
    command = [[silent! lcd %:p:h]],
})

-- Default makeprg
vim.api.nvim_create_autocmd("BufEnter", {
    pattern = "*",
    group = vim.api.nvim_create_augroup("all_set_make", { clear = true }),
    callback = function()
        vim.opt.makeprg = "make"
    end,
})

-- Project root user commands
local pr = require("user.project_root")
vim.api.nvim_create_user_command("MyProjectRoot", pr.find_project_root, { nargs = 0 })
vim.api.nvim_create_user_command("MyPrintProjectRoot", pr.print_project_root, { nargs = 0 })

-- Python macro
local utils = require("user.utils")
utils.set_macro('p', 'yoprint(f"{p=}")')
