local function get_python_path(root_dir)
  -- Use project-local venv if it exists
  local venv_python = root_dir .. "/.venv/bin/python"
  if vim.fn.executable(venv_python) == 1 then
    return venv_python
  end
  -- Fallback to system
  return vim.fn.exepath("python3") or "python3"
end

return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      local root = require("user.project_root").find_project_root()

      vim.lsp.config("pyright", {
        install = function(config)
          config.settings.python.pythonPath = get_python_path(config.root_dir or root)
        end,

        settings = {
          python = {
            analysis = {
              diagnosticMode = "openFilesOnly",
              indexing = false,
              useLibraryCodeForTypes = true,
              typeCheckingMode = "basic",
            },
          },
        },
      })

      -- Start the server
      if #vim.lsp.get_clients({ name = "pyright" }) == 0 then
        vim.lsp.enable("pyright")
      end
    end,
  },
}
