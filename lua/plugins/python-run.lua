local function get_python_path(root_dir)
  local venv_python = root_dir .. "/.venv/bin/python"
  if vim.fn.executable(venv_python) == 1 then
    return venv_python
  end
  return vim.fn.exepath("python3") or "python3"
end

return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      local root = require("user.project_root").find_project_root()

      vim.api.nvim_create_user_command("PyRun", function()
        local run_cmd = get_python_path(root)
        vim.cmd("sp | term " .. run_cmd .. " " .. vim.fn.expand("%"))
        vim.cmd("startinsert")
      end, {})

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "python",
        callback = function()
          vim.keymap.set("n", "<localleader><localleader>", ":PyRun<CR>", { buffer = true, desc = "Python run" })
        end,
      })
    end,
  },
}
