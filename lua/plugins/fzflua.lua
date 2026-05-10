return {
  "ibhagwan/fzf-lua",
  optional = true,
  config = function()
    local fzf = require("fzf-lua")

    -- Layout presets
    local default_layout = { height = 0.9, width = 0.9, preview = { layout = "vertical", vertical = "down:60%" } }
    local ivy_layout = { height = 0.3, width = 1.0, row = 1.0, preview = { hidden = "hidden" } }

    fzf.setup({
      -- Uncomment to set default layout for all pickers:
      -- winopts = default_layout,
      git = {
        status = {
          winopts = default_layout,
        },
        commits = {
          winopts = default_layout,
        },
      },
    })
  end,
}
