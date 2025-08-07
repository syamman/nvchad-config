require "nvchad.options"

local function copy(lines, _)
    require("osc52").copy(table.concat(lines, "\n"))
end

local function paste()
    return { vim.fn.split(vim.fn.getreg "", "\n"), vim.fn.getregtype "" }
end

local o = vim.o
o.shiftwidth = 4
o.tabstop = 4
o.cursorlineopt = "both"

vim.keymap.set("n", "<leader>c", '"+y')
vim.keymap.set("n", "<leader>cc", '"+yy')
-- vim.g.clipboard = {
--     name = "osc52",
--     copy = { ["+"] = copy, ["*"] = copy },
--     paste = { ["+"] = paste, ["*"] = paste },
-- }

-- vim.g.clipboard = {
--     name = "win32yank",
--     copy = {
--         ["+"] = "win32yank.exe -i --crlf",
--         ["*"] = "win32yank.exe -i --crlf",
--     },
--     paste = {
--         ["+"] = "win32yank.exe -o --lf",
--         ["*"] = "win32yank.exe -o --lf",
--     },
--     cache_enabled = 0,
-- }

-- Now the '+' register will copy to system clipboard using OSC52
