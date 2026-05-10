return {
  {
    "neovim/nvim-lspconfig",
    optional = true,
    ft = "go",
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "go",
        group = vim.api.nvim_create_augroup("go_run", { clear = true }),
        callback = function()
          vim.keymap.set("n", "<localleader>r",
            ":sp<CR>:term go run .<CR> :startinsert<CR>",
            { buffer = true, desc = "Go run" })
          vim.keymap.set("n", "<localleader>t",
            ":!go test ./...<CR>",
            { buffer = true, desc = "Go test" })
        end,
      })
    end,
  },
}
