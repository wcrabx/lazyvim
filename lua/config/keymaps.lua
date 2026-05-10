-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--

-- from https://youtu.be/5PIiKDES_wc?t=407
vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>")

-- Disable default <leader>S (Select Scratch Buffer) to reclaim it for search
vim.keymap.del("n", "<leader>S")

-- Re-apply Snacks git_log for <leader>gl (FzfLua was overriding it)
vim.keymap.set("n", "<leader>gl", function()
  require("snacks").picker.git_log({ cwd = require("lazyvim.util").root.git() })
end, { desc = "Git Log" })

-- Custom command: :Q for :qall
vim.api.nvim_create_user_command("Q", "qall", {})

-- Primeagen-style centering motions
vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
vim.keymap.set("n", "<C-k>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cnext<CR>zz")

-- Buffer tab navigation
vim.keymap.set("n", "<TAB>", ":bnext<CR>")
vim.keymap.set("n", "<S-TAB>", ":bprevious<CR>")

-- Clear highlighting
vim.keymap.set("n", "<Esc>", require("user.utils").clear_highlighting)

-- Operator-pending shortcuts
vim.keymap.set("o", "p", "i(")
vim.keymap.set("o", "s", "i'")
vim.keymap.set("o", "S", 'i"')
vim.keymap.set("o", "o", "i{")

-- Visual: better indenting + move selection
vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

require("which-key").add({
  -- By being 'Terminal' is gets the right icon
  { "<leader>t", group = "Terminal" },
  {
    "<leader>tg",
    function()
      Snacks.lazygit.log()
    end,
    desc = "Lazygit log",
  },
  {
    "<leader>tl",
    function()
      Snacks.lazygit()
    end,
    desc = "Lazygit",
  },
  {
    "<leader>tt",
    function()
      Snacks.terminal()
    end,
    desc = "Toggle Terminal",
  },
  { "<localleader>x", group = "Executable" },
  { "<localleader>xX", "<cmd>!chmod +x %<CR>", desc = "make executable" },
  { "<localleader>xx", "<cmd>source %<CR>", desc = "source file" },
  { "<localleader>w", group = "Window" },
  { "<localleader>ww", "<C-W>o", desc = "only window" },
  { "<localleader>w,", "<C-W>c", desc = "close window" },
  { "<localleader>;", "mqA;<ESC>`q", desc = "append ;" },
  { "<localleader>:", "mqA:<ESC>`q", desc = "append :" },
  { "<localleader>c", [[:<C-u>%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], desc = "change word" },
  { "<localleader>p", "<cmd>MarkdownPreview<CR>", desc = "Markdown preview" },
})
