-- lua/plugins/mason.lua
return {
    {
        "mason-org/mason.nvim",
        build = ":MasonUpdate",
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        },
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            ensure_installed = {
                "basedpyright",
                "bashls",
                "clangd",
                "cssls",
                "djlsp",
                "emmet_language_server",
                "eslint",
                "html",
                "jsonls",
                "lua_ls",
                "neocmake",
                "ruff",
                "rust_analyzer",
                "sqlls",
                "tailwindcss",
                "vtsls",
            },
            -- Servers are enabled manually in lua/core/lsp.lua
            automatic_enable = false,
        },
    },
}
