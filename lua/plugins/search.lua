return {
  "nvim-telescope/telescope.nvim",
  optional = false, -- must load: extends telescope with custom search functions
  config = function()
    -- print("[search.lua] config function started")
    local tb = require("telescope.builtin")
    local themes = require("telescope.themes")
    local config_dir = vim.fn.stdpath("config")
    local plugin_dir = vim.fn.stdpath("data") .. "/lazy"
    -- print("[search.lua] config_dir:", config_dir)
    -- print("[search.lua] plugin_dir:", plugin_dir)
    local function proot()
      return require("user.project_root").find_project_root()
    end

    local function search(dir, title)
      tb.live_grep(themes.get_ivy({
        cwd = dir,
        prompt_title = "🔍 " .. title,
        additional_args = { "--hidden", "--glob=!.git/" },
      }))
    end

    local function find(dir, title)
      tb.find_files(themes.get_ivy({ cwd = dir, prompt_title = " " .. title }))
    end

    -- User commands (backward compat with old MyXxx commands)
    -- print("[search.lua] Creating user commands...")
    vim.api.nvim_create_user_command("MyConfigSearch", function()
      search(config_dir, "nvim config")
    end, {})
    -- print("[search.lua] Created MyConfigSearch")
    vim.api.nvim_create_user_command("MyConfigFind", function()
      find(config_dir, "nvim config")
    end, {})
    vim.api.nvim_create_user_command("MyPluginSearch", function()
      search(plugin_dir, "plugins")
    end, {})
    vim.api.nvim_create_user_command("MyPluginFind", function()
      find(plugin_dir, "plugins")
    end, {})
    vim.api.nvim_create_user_command("MyProjectsSearch", function()
      search("~/Projects", "~/Projects")
    end, {})
    vim.api.nvim_create_user_command("MyLocalProjectSearch", function()
      search(proot(), proot())
    end, {})
    vim.api.nvim_create_user_command("MyLocalProjectFind", function()
      find(proot(), proot())
    end, {})

    -- print("[search.lua] Adding which-key bindings...")
    require("which-key").add({
      { "<leader>F", group = "󰈔 Find" },
      {
        "<leader>Fc",
        function()
          find(config_dir, "nvim config")
        end,
        desc = "config",
      },
      {
        "<leader>Fe",
        function()
          find(plugin_dir, "plugins")
        end,
        desc = "plugins",
      },
      {
        "<leader>Fp",
        function()
          find("~/Projects", "~/Projects")
        end,
        desc = "~/Projects",
      },
      {
        "<leader>Fl",
        function()
          find(proot(), proot())
        end,
        desc = "project root",
      },
      { "<leader>S", group = " Search" },
      {
        "<leader>Sc",
        function()
          search(config_dir, "nvim config")
        end,
        desc = "config",
      },
      {
        "<leader>Se",
        function()
          search(plugin_dir, "plugins")
        end,
        desc = "plugins",
      },
      {
        "<leader>Sp",
        function()
          search("~/Projects", "~/Projects")
        end,
        desc = "~/Projects",
      },
      {
        "<leader>Sl",
        function()
          search(proot(), proot())
        end,
        desc = "project root",
      },
      {
        "<leader>Sw",
        function()
          tb.grep_string({ cwd = proot(), word_match = "-w" })
        end,
        desc = "word (project)",
      },
    })
    -- print("[search.lua] config function completed")
  end,
}
