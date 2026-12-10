-- lsp/emmet_language_server.lua
-- Emmet support for HTML5, CSS3, JSX, and TSX
return {
    cmd = { "emmet-language-server", "--stdio" },
    filetypes = {
        "css",
        "html",
        "htmldjango",
        "javascriptreact",
        "less",
        "sass",
        "scss",
        "typescriptreact",
    },
    root_markers = { ".git", "package.json" },
}
