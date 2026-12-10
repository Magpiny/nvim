-- lsp/lua.lua
-- Extensive Lua / Neovim LuaJIT configuration
return {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { { ".luarc.json", ".luarc.jsonc" }, ".stylua.toml", "stylua.toml", ".git" },
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
                pathStrict = false,
            },
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                checkThirdParty = false,
            },
            completion = {
                callSnippet = "Replace",
                displayContext = 5,
            },
            hint = {
                enable = true,
                arrayIndex = "Auto",
                paramName = "All",
                paramType = true,
                semicolon = "Disable",
                setType = true,
            },
            signatureHelp = { enabled = true },
            telemetry = { enable = false },
        },
    },
}
