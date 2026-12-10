-- lua/plugins/init.lua
-- Plugins that need no dedicated config file.

return {
    { "tpope/vim-repeat" },
    { "tpope/vim-fugitive" },
    { "preservim/tagbar", cmd = { "TagbarToggle", "TagbarOpen", "TagbarClose" } },
    { "folke/which-key.nvim", opts = {} },

    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },

    {
        "folke/todo-comments.nvim",
        event        = "VimEnter",
        dependencies = { "nvim-lua/plenary.nvim" },
        opts         = { signs = true },
    },
}
