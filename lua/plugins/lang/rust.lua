return {
  {
    "neovim/nvim-lspconfig",
    optional = true,
    ft = "rust",
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "rust",
        group = vim.api.nvim_create_augroup("rust_run", { clear = true }),
        callback = function()
          vim.keymap.set("n", "<localleader>,",
            ":sp<CR>:term cargo run<CR> :startinsert<CR>",
            { buffer = true, desc = "Cargo run" })
        end,
      })
    end,
  },
}
