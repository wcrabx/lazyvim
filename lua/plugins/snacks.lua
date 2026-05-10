-- see https://github.com/folke/snacks.nvim
-- https://www.youtube.com/watch?v=rc3LMw4QCec
return {
  "folke/snacks.nvim",
  enabled = true,
  priority = 1000,
  lazy = false,
  opts = {
    bigfile = { enabled = true },
    notifier = { enabled = true },
    quickfile = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
    dim = { enabled = true },
    picker = {
      enabled = true,
    },
  },
}
