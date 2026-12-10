-- lsp/html.lua
-- Extensive HTML5 LSP configuration
return {
    cmd = { "vscode-html-language-server", "--stdio" },
    filetypes = { "html", "htmldjango", "templ" },
    root_markers = { "package.json", ".git" },
    init_options = {
        provideFormatter = true,
        embeddedLanguages = { css = true, javascript = true },
        configurationSection = { "html", "css", "javascript" },
    },
    settings = {
        html = {
            format = {
                templating = true,
                wrapLineLength = 120,
                wrapAttributes = "auto",
            },
            hover = {
                documentation = true,
                references = true,
            },
            validate = {
                scripts = true,
                styles = true,
            },
            autoClosingTags = true,
            autoCreateQuotes = true,
        },
    },
}
