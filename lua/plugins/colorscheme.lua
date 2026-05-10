return {
  -- Add the nightfly plugin
  {
    "bluz71/vim-nightfly-colors",
    name = "nightfly",
    lazy = false,
    priority = 1000, -- Load this before everything else
  },

  -- Configure LazyVim to use it
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "nightfly",
    },
  },
}

-- return {
--   "bluz71/vim-nightfly-guicolors",
--   priority = 1000,
--   config = function()
--     vim.cmd.colorscheme("nightfly")
--   end,
-- }
