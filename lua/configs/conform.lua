local options = {}

options.formatters_by_ft = {
    --> Idomatic
    lua = { "stylua" },

    --> Default
    css = { "prettier" },
    html = { "prettier" },
    go = { "goimports" },

    --> Interpreted
    javascript = { "prettier" },
    python = { "black" },

    --> System Language
    sh = { "shfmt" },
    zsh = { "shfmt" },
    -- sh = { "beautysh" },
    -- zsh = { "beautysh" },
}

return options
