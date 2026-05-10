return {
  {
    dir = vim.fn.stdpath("config") .. "/lua/user",
    name = "floatty",
    event = "VeryLazy",
    keys = {
      {
        "<leader>hp",
        function()
          require("user.floatty").run_python()
        end,
        desc = "Run Floatty Python",
      },
      {
        "<leader>hh",
        function()
          require("user.floatty").test()
        end,
        desc = "Run Floatty Test",
      },
      {
        "<leader>ht",
        function()
          require("user.floatty").toggle_terminal()
        end,
        desc = "Toggle Floatty Terminal",
      },
      {
        "<leader>hc",
        function()
          require("user.floatty").create_terminal()
        end,
        desc = "Create Floatty Terminal",
      },
    },
    config = function()
      require("user.floatty")
      vim.api.nvim_create_user_command("FloattyTest", function()
        Floatty.test()
      end, { desc = "Run Floatty test" })
      vim.api.nvim_create_user_command("Floatty", function(opts)
        local args = opts.args ~= "" and opts.args or nil
        Floatty.create_terminal(args)
        -- require("floatty").create_terminal(args)
      end, { desc = "Create Floatty terminal", nargs = "?" })

      require("which-key").add({
        { "<leader>h", group = " Floatty" },
      })
    end,
  },
}
