-- Set Global G with useful functions on it

G = {}

G.expand_home = vim.fn.expand

G.trim = function(s)
	return s:match("^()%s*$") and "" or s:match("^%s*(.*%S)")
end
G.pp = vim.print
--G.pp = vim.pretty_print

-- https://gitlab.com/AckslD/config/-/blob/master/nvim/lua/funcs/global.lua
G.ifHas = function(plugin_name, callback, default)
	local has_plugin, plugin = pcall(require, plugin_name)
	if has_plugin then
		return callback(plugin)
	else
		if default ~= nil then
			return default()
		end
	end
end

-- useful for realoading require'd packages and debugging
-- needs to be within vimscript otherewise it's hard to
-- reload the lua and the point of this it to show what's loaded.
-- lua require caches packages
G.listModules = function(name)
	for k, _ in pairs(package.loaded) do
		if not name or string.find(k, name) then
			print("Module", k)
		end
	end
end

G.reloadModules = function(name)
	for k, _ in pairs(package.loaded) do
		if not name or string.find(k, name) then
			print("Reloading", k)
			package.loaded[k] = nil
			require(k)
		end
	end
end
G.debug_aucmd = function(event)
	if event == nil then
        event = "BufEnter"
	end
    local group = vim.api.nvim_create_augroup("my_debug_file_type", {clear=true})
    vim.api.nvim_create_autocmd(event,  {
        pattern = "*",
        callback=function()
            local data = {
                -- https://www.youtube.com/watch?v=HR1dKKrOmDs
                -- https://www.youtube.com/watch?v=ekMIIAqTZ34
                -- These are the availble variables
                buf = vim.fn.expand('<abuf>'),
                file = vim.fn.expand('<afile>'),
                match = vim.fn.expand('<amatch>'),
            }
            vim.schedule(function()
                print("My AUCMD debug called for event '" .. event.. "'")
                print(vim.inspect(data))
            end)
        end,
        group=group,
    })
end
