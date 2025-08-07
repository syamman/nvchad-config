return {
    "folke/zen-mode.nvim",
    opts = {
        window = {
            backdrop = 0.95,        -- dim background subtly
            width = 80,             -- limit text width for focus
            options = {
                signcolumn = "no",  -- hide signcolumn
                number = false,     -- disable line numbers
                relativenumber = false,
                cursorline = false, -- remove cursorline noise
                foldcolumn = "0",   -- clean edge
                list = false,       -- no whitespace markers
            },
        },
        plugins = {
            options = {
                enabled = true,
                ruler = false,       -- hide ruler in cmd
                showcmd = false,     -- hide command in last line
            },
            twilight = { enabled = false }, -- disable code dimming
            gitsigns = { enabled = false },
            tmux = { enabled = false },
        },
        on_open = function()
            vim.cmd("hi Normal guibg=NONE ctermbg=NONE") -- true transparent
        end,
        on_close = function()
            -- any cleanup can go here
        end,
    },
}

-- zen-mode.nvim
