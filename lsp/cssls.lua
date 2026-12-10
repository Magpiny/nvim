-- lsp/cssls.lua
-- Extensive CSS3 / SCSS / LESS LSP configuration
return {
    cmd = { "vscode-css-language-server", "--stdio" },
    filetypes = { "css", "scss", "less" },
    root_markers = { "package.json", ".git" },
    init_options = {
        provideFormatter = true,
    },
    settings = {
        css = {
            validate = true,
            lint = {
                unknownAtRules = "ignore",
                duplicateProperties = "warning",
                emptyRules = "warning",
                zeroUnits = "warning",
            },
            hover = {
                documentation = true,
                references = true,
            },
        },
        scss = {
            validate = true,
            lint = {
                unknownAtRules = "ignore",
                duplicateProperties = "warning",
            },
        },
        less = {
            validate = true,
            lint = {
                unknownAtRules = "ignore",
                duplicateProperties = "warning",
            },
        },
    },
}
