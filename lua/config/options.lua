-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--

require("user.globals")

vim.g.maplocalleader = ","

vim.o.number = true -- Enable line numbers
vim.o.relativenumber = true -- Enable relative line numbers
vim.o.tabstop = 4 -- Set tab width to 4 spaces
vim.o.shiftwidth = 4 -- Set indentation width
vim.o.expandtab = true -- Use spaces instead of tabs
vim.opt.showtabline = 0 -- Never show tabline

vim.opt.clipboard = "unnamedplus"
vim.opt.scrolloff = 8
vim.opt.inccommand = "split"
vim.opt.grepprg = "rg --vimgrep --smart-case --follow"
vim.opt.backup = true
vim.opt.backupdir = os.getenv("HOME") .. "/.nvim/backup"
vim.opt.undodir = os.getenv("HOME") .. "/.nvim/undodir"
vim.opt.wrap = false
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.cursorline = true
vim.opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

vim.g.fzf_layout = { window = { width = 0.95, height = 0.95 } }
vim.g.fzf_preview_window = { "up:60%:+{2}-/2", "ctrl-/" }

-- Clear shell's FZF env vars to avoid conflicts
vim.fn.setenv("FZF_DEFAULT_OPTS", "")
