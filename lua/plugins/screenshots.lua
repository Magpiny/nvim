-- Code snippet screenshotting tool (codesnap.nvim v2)
return {
    "mistricky/codesnap.nvim",
    cmd = { "CodeSnap", "CodeSnapSave", "CodeSnapHighlight", "CodeSnapSaveHighlight", "CodeSnapASCII" },
    opts = {
        save_path = "~/Pictures/CodeSnippets",
        show_workspace = true,
        show_line_number = true,
        snapshot_config = {
            -- Background: solid color (replaces v1 bg_theme = "default" and bg_color)
            background = "#535c68",
            -- Watermark configuration (v2 schema)
            watermark = {
                content = "🇰🇪 @mag_piny", -- Note: flag emojis like 🇰🇪 render as tofu boxes in bundled fonts
                font_family = "CaskaydiaCove Nerd Font", -- "Pacifico" for cursive, or "CaskaydiaCove Nerd Font" if using nerd icons
                color = "#ffffff",
            },
            code_config = {
                font_family = "CaskaydiaCove Nerd Font",
                breadcrumbs = {
                    enable = true,
                    separator = "/",
                },
            },
            window = {
                mac_window_bar = true,
                title_config = {
                    font_family = "Pacifico",
                    color = "#ffffff",
                },
            },
        },
    },
    config = function(_, opts)
        local codesnap = require("codesnap")
        codesnap.setup(opts)

        -- Enhance CodeSnapSave to autosave timestamped images to save_path when no argument is passed
        vim.api.nvim_create_user_command("CodeSnapSave", function(cmd_opts)
            local dir = vim.fn.expand(opts.save_path or "~/Pictures/CodeSnippets")
            if vim.fn.isdirectory(dir) == 0 then
                vim.fn.mkdir(dir, "p")
            end

            local filepath
            if cmd_opts.args and cmd_opts.args ~= "" then
                local arg = cmd_opts.args
                if arg:match("^[/~]") or arg:match("/") then
                    filepath = vim.fn.expand(arg)
                else
                    filepath = dir .. "/" .. arg
                end
                if not filepath:match("%.png$") then
                    filepath = filepath .. ".png"
                end
            else
                local filename = string.format("CodeSnap_%s.png", os.date("%Y-%m-%d_%H-%M-%S"))
                filepath = dir .. "/" .. filename
            end

            codesnap.save(filepath)
        end, { nargs = "*", range = "%", force = true })
    end,
}
