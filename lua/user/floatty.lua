local M = {}

-- Store terminal buffer and window IDs
M.terminal = {
    buf = nil,
    win = nil,
}

M.test = function()
    vim.notify("Passed")
end

M.new_window_for_buf = function(buf)
    local max_height = vim.api.nvim_win_get_height(0)
    local max_width = vim.api.nvim_win_get_width(0)

    local height = math.floor(max_height * 0.8)
    local width = math.floor(max_width * 0.8)

    local row = math.floor((max_height - height) / 2)
    local col = math.floor((max_width - width) / 2)

    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        height = height,
        width = width,
        col = col,
        row = row,
        border = "single",
    })

    return buf, win
end

M.new_window = function()
    local buf, win = M.new_window_for_buf(vim.api.nvim_create_buf(false, true))
    vim.api.nvim_set_option_value("bufhidden", "hide", { buf = buf })
    return buf, win
end

M.create_terminal = function(cmd)
    -- Close existing terminal window if open
    if M.terminal.win and vim.api.nvim_win_is_valid(M.terminal.win) then
        vim.api.nvim_win_close(M.terminal.win, true)
        M.terminal.win = nil
    end

    -- Create new window and buffer
    local buf, win = M.new_window()
    M.terminal.buf = buf
    M.terminal.win = win

    -- Use default shell if cmd is nil or empty
    local term_cmd = cmd and cmd ~= "" and cmd or vim.o.shell
    vim.api.nvim_buf_call(buf, function()
        vim.cmd.term(term_cmd)
        vim.cmd("startinsert")
    end)

    -- Set terminal-mode keymapping for toggling
    vim.api.nvim_buf_set_keymap(buf, "t", "<C-t>", "<Cmd>lua require('floatty').toggle_terminal()<CR>", {
        noremap = true,
        silent = true,
        desc = "Toggle Floatty Terminal",
    })

    -- Close window when terminal process exits
    vim.api.nvim_create_autocmd("TermClose", {
        buffer = buf,
        callback = function(event)
            local win_id = event.win_id or M.terminal.win
            if win_id and vim.api.nvim_win_is_valid(win_id) then
                vim.api.nvim_win_close(win_id, true)
            end
            M.terminal.win = nil
            M.terminal.buf = nil
        end,
        once = true,
    })
end

M.toggle_terminal = function()
    if M.terminal.win and vim.api.nvim_win_is_valid(M.terminal.win) then
        -- Hide the window
        vim.api.nvim_win_hide(M.terminal.win)
        M.terminal.win = nil
    elseif M.terminal.buf and vim.api.nvim_buf_is_valid(M.terminal.buf) then
        local _, w = M.new_window_for_buf(M.terminal.buf)
        M.terminal.win = w
        vim.cmd("startinsert")
    else
        -- No terminal exists; create a new one
        M.create_terminal()
    end
end

M.run_python = function()
    local file = vim.fn.expand("%:p")
    if file == "" or vim.bo.filetype ~= "python" then
        vim.notify("No Python file open or not a Python buffer", vim.log.levels.ERROR)
        return
    end
    local dir = vim.fn.fnamemodify(file, ":h")
    local cmd = "cd " .. vim.fn.shellescape(dir) .. " && python " .. vim.fn.shellescape(file)
    cmd = cmd .. "; pwd;read -P 'Press Enter to continue...'"
    M.create_terminal(cmd)
end

_G.Floatty = M

return M
