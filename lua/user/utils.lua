local M = {}

-- Import & assign the map() function from the utils module
-- usage:
-- local map = require("user.utils").map

-- This is a better cache lib from cmp.utils.cache.
-- NOTE copied to user.cache as cmp will be replaced by blink.cmp
local cache = require("user.cache")

M.short_current_path_cache = cache.new()

function M.map(mode, lhs, rhs, opts)
    local options = { noremap = true }
    if opts then
        options = vim.tbl_extend("force", options, opts)
    end
    vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end

function M.set_keymap(mode, opts, keymaps)
    -- https://gitlab.com/AckslD/config/-/blob/master/nvim/lua/keys.lua#L3
    for _, keymap in ipairs(keymaps) do
        vim.api.nvim_set_keymap(mode, keymap[1], keymap[2], vim.tbl_extend("force", opts, keymap[3] or {}))
    end
end

function M.split_string(inputstr, sep)
    if sep == nil then
        sep = "%s"
    end
    local t = {}
    for str in string.gmatch(inputstr, "([^" .. sep .. "]+)") do
        table.insert(t, str)
    end
    return t
end

function M.prefix_list(tab, prefix)
    local t = {}
    for _, v in pairs(tab) do
        table.insert(t, prefix .. v)
    end
    return t
end

function M.split_path(path)
    local t = {}
    for word in string.gmatch(path, "([^/]+)") do
        table.insert(t, word)
    end
    return t
end

function M.table_length(tab)
    local count = 0
    for _ in pairs(tab) do
        count = count + 1
    end
    return count
end

function M.pp(tab)
    for k, v in pairs(tab) do
        print("PP", k, "->", v)
    end
end

-- bind this to ESC to clear search highlights
function M.clear_highlighting()
    vim.cmd("nohlsearch")
    vim.lsp.buf.clear_references()
    G.ifHas("hlslens.main", function(hlslens)
        hlslens.stop()
    end)
    --[[
	G.ifHas("notify", function(notify)
		if notify then
			if pcall(notify.dismiss) then
				print("notify.dismiss OK")
			else
				--notify.dismiss()
				print("notify.dismiss BAD")
			end
		end
	end)
    ]] --
end

function M.startswith(text, prefix)
    return text:find(prefix, 1, true) == 1
end

function M.remove_prefix(path, to_remove)
    if path == "" then
        return path
    end
    return M.short_current_path_cache:ensure(path, function()
        --- This seems to be called a lot by lualine so we are caching results
        -- print('P?' .. text .. '-->' .. to_remove)
        local retval = path
        if M.startswith(path, to_remove) then
            local length = string.len(to_remove)
            -- don't try and pass in a preamble as it failed for me.
            -- retval = "" .. M.basename(to_remove) .. "" .. string.sub(path, length + 2)
            retval = string.sub(path, length + 2)
        end
        return retval
    end)
end

function M.short_current_path()
    return M.remove_prefix(vim.api.nvim_buf_get_name(0), require("user.project_root").find_project_root())
end

function M.short_project_root()
    return M.basename(require("user.project_root").find_project_root())
end

function M.basename(str)
    local name = string.gsub(str, "(.*/)(.*)", "%2")
    return name
end

function M.get_macro(reg)
    -- Some keys (e.g. <C-F>) have different representations when they are recorded
    -- versus when they are a result of vim.api.nvim_replace_termcodes (for example).
    -- This ensures that whenever we are manually doing something with register contents,
    -- they are always consistent.
    return vim.api.nvim_replace_termcodes(vim.fn.keytrans(vim.fn.getreg(reg)), true, true, true)
end

function M.set_macro(reg, recording)
    vim.fn.setreg(reg, recording, "c")
end

return M
