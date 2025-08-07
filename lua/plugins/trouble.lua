return {
    "folke/trouble.nvim",
    cmd = { "TroubleToggle", "Trouble" },
    keys = {
        {
            "<leader>dd",
            function()
                require("trouble").toggle { mode = "document_diagnostics" }
            end,
            desc = "Diagnostics: Current Buffer",
            mode = "n",
        },
        {
            "<leader>dD",
            function()
                require("trouble").toggle { mode = "workspace_diagnostics" }
            end,
            desc = "Diagnostics: Workspace",
            mode = "n",
        },
        {
            "<leader>dn",
            function()
                require("trouble").next { skip_groups = true, jump = true }
            end,
            desc = "Diagnostics: Next",
            mode = "n",
        },
        {
            "<leader>dp",
            function()
                require("trouble").previous { skip_groups = true, jump = true }
            end,
            desc = "Diagnostics: Prev",
            mode = "n",
        },
    },
    opts = {
        use_diagnostic_signs = true,
        auto_open = false,
        auto_close = false,
        auto_preview = false,
        signs = {
            error = "",
            warning = "",
            hint = "",
            information = "",
        },
    },
}
