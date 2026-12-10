return {
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {
            defaults = {
                prompt_prefix = "   ",
                selection_caret = " ❯ ",
                entry_prefix = "   ",
                borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                layout_strategy = "horizontal",
                layout_config = {
                    horizontal = {
                        prompt_position = "top",
                        preview_width = 0.55,
                    },
                },
                sorting_strategy = "ascending",
            },
        },
    },
}
