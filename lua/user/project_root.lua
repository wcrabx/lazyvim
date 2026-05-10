local u = require("user.utils")

local M = {}

local cache = require("user.cache")

M.project_root_cache = cache.new()


M.debug = false

-- meant to work but not convinced.
-- require('lspconfig/util').root_pattern('.venv', '.git')()

-- markers of a root in a source tree
M.dir_markers = {
    ".git",
    "_darcs",
    ".hg",
    ".bzr",
    ".svn",
    ".venv",
}
M.file_markers = {
    "build.xml",
    "Makefile",
    "package.json",
    "elm.json",
    "requirements.txt",
    "pyproject.toml",
    "Cargo.toml",
}
function M.print_project_root()
    print(M.find_project_root())
end

function M.find_project_root()
    -- Seach up from CWD of current file looking
    -- for a directory that looks like the root of a project.
    local cwd_of_file = vim.fn.expand("%:p:h", true)
    local cached_root = M.project_root_cache:get(cwd_of_file)
    if cached_root then
        return cached_root
    end
    if M.debug then
        print("CWD   ", cwd_of_file)
    end
    local elems = u.split_path(cwd_of_file)
    local n = u.table_length(elems)
    local sep = "/"
    for i = n, 0, -1 do
        local dir = sep .. table.concat({ unpack(elems, 1, i) }, sep)
        if M.debug then
            print("DIR   ", dir)
        end
        if #dir == 1 then
            -- at root so stop double sep
            dir = ""
        end
        for _, mark in pairs(M.dir_markers) do
            local tocheck = dir .. sep .. mark
            if M.debug then
                print("DCHECK", tocheck, vim.fn.isdirectory(tocheck))
            end
            if vim.fn.isdirectory(tocheck) > 0 then
                if M.debug then
                    print("DFOUND", tocheck)
                end
                M.project_root_cache:set(cwd_of_file, dir)
                return dir
            end
        end
        for _, mark in pairs(M.file_markers) do
            local tocheck = dir .. sep .. mark
            if M.debug then
                print("FCHECK", tocheck)
            end
            if vim.fn.filereadable(tocheck) > 0 then
                if M.debug then
                    print("FFOUND", tocheck)
                end
                M.project_root_cache:set(cwd_of_file, dir)
                return dir
            end
        end
    end

    -- getting here means we found nothing
    return cwd_of_file
end

return M
