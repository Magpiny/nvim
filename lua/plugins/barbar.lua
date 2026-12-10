return {
    {
        "romgrk/barbar.nvim",
        dependencies = {
            "lewis6991/gitsigns.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        init = function()
            vim.g.barbar_auto_setup = false
        end,
        opts = {
            animation = true,
            clickable = true,
            no_name_title = "untitled",
            tabpages = true,
            minimum_padding = 1,
            maximum_padding = 2,
            sidebar_filetypes = {
                ["neo-tree"] = { event = "BufWipeout", text = " 󰙅 Explorer" },
            },
            icons = {
                buffer_index = "superscript",
                buffer_number = false,
                button = "",
                diagnostics = {
                    [vim.diagnostic.severity.ERROR] = { enabled = true, icon = " " },
                    [vim.diagnostic.severity.WARN] = { enabled = true, icon = " " },
                    [vim.diagnostic.severity.INFO] = { enabled = true, icon = " " },
                    [vim.diagnostic.severity.HINT] = { enabled = true, icon = " " },
                },
                gitsigns = {
                    added = { enabled = true, icon = "+" },
                    changed = { enabled = true, icon = "~" },
                    deleted = { enabled = true, icon = "-" },
                },
                filetype = {
                    custom_colors = false,
                    enabled = true,
                },
                -- Rounded pill caps (paired with Buffer*Sign highlights in colorscheme.lua)
                separator = { left = "", right = "" },
                separator_at_end = false,
                modified = { button = "●" },
                pinned = { button = "", filename = true },
                preset = "default",
                alternate = { filetype = { enabled = true } },
                current = { buffer_index = true },
                inactive = {
                    button = "×",
                    separator = { left = "", right = "" },
                },
                visible = {
                    modified = { buffer_number = false },
                    separator = { left = "", right = "" },
                },
            },
        },
        branch = "master",
    },
}
