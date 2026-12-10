return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    -- <leader>e toggle keymap is defined in lua/core/keymaps.lua
    opts = {
        close_if_last_window = true,
        window = {
            width = 30,
            mappings = {
                ["<space>"] = "none",
            },
        },
        filesystem = {
            filtered_items = {
                visible = true,
                hide_dotfiles = true,
                hide_gitignored = true,
                hide_by_name = {
                    "node_modules",
                    "target",
                    "build",
                },
            },
            follow_current_file = { enabled = true },
        },
    },
}
