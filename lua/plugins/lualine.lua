-- lua/plugins/lualine.lua
-- Clean hairline statusline with transparent background (no mismatched oval glyphs)
return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local kanagawa_theme = require("lualine.themes.kanagawa")
            -- Hairline style: transparent background across every section;
            -- mode & location keep their vibrant mode color as bold foreground text.
            for _, mode in pairs(kanagawa_theme) do
                if mode.a then
                    mode.a = { fg = mode.a.bg, bg = "NONE", gui = "bold" }
                end
                if mode.b then
                    mode.b.bg = "NONE"
                end
                if mode.c then
                    mode.c.bg = "NONE"
                end
                if mode.z then
                    mode.z = { fg = mode.a and mode.a.fg or mode.z.bg, bg = "NONE", gui = "bold" }
                end
            end

            local function timestamp()
                local raw = os.date("%a %d %B | %I:%M %p")
                raw = raw:gsub(" 0(%d) ", " %1 "):gsub("| 0(%d):", "| %1:")
                return "󰥔 " .. raw
            end

            require("lualine").setup({
                options = {
                    theme = kanagawa_theme,
                    globalstatus = true,
                    section_separators = "",
                    component_separators = { left = "│", right = "│" },
                    disabled_filetypes = {
                        statusline = { "dashboard" },
                    },
                },
                sections = {
                    lualine_a = {
                        {
                            function()
                                return "▎"
                            end,
                            padding = { left = 0, right = 1 },
                            separator = "",
                        },
                        { "mode", padding = { left = 0, right = 1 } },
                    },
                    lualine_b = {
                        { "branch", icon = "" },
                        { "diff", symbols = { added = "+", modified = "~", removed = "-" } },
                    },
                    lualine_c = {
                        {
                            "diagnostics",
                            sources = { "nvim_diagnostic" },
                            sections = { "error", "warn", "info", "hint" },
                            diagnostics_color = {
                                error = "DiagnosticError",
                                warn  = "DiagnosticWarn",
                                info  = "DiagnosticInfo",
                                hint  = "DiagnosticHint",
                            },
                            symbols          = { error = " ", warn = " ", info = " ", hint = " " },
                            colored          = true,
                            update_in_insert = false,
                            always_visible   = false,
                        },
                        { "filename", path = 1, symbols = { modified = " ●", readonly = " ", unnamed = "[No Name]" } },
                    },
                    lualine_x = {
                        { "filetype", icon_only = false },
                    },
                    lualine_y = {
                        { timestamp },
                        { "progress" },
                    },
                    lualine_z = {
                        { "location", padding = { left = 1, right = 0 } },
                        {
                            function()
                                return "▕"
                            end,
                            padding = { left = 1, right = 0 },
                            separator = "",
                        },
                    },
                },
            })
        end,
    },
}
