-- lua/plugins/markdown.lua
return {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
        enabled = true,
        max_file_size = 1.5, -- MB
    },
}
