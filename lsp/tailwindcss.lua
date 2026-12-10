-- lsp/tailwindcss.lua
-- Tailwind CSS LSP for HTML5, CSS3, React (JSX/TSX), and Django templates
return {
    cmd = { "tailwindcss-language-server", "--stdio" },
    filetypes = {
        "css",
        "scss",
        "less",
        "html",
        "htmldjango",
        "javascriptreact",
        "typescriptreact",
    },
    root_markers = {
        "tailwind.config.js",
        "tailwind.config.cjs",
        "tailwind.config.mjs",
        "tailwind.config.ts",
        "postcss.config.js",
        "postcss.config.cjs",
        "postcss.config.mjs",
        "postcss.config.ts",
    },
    settings = {
        tailwindCSS = {
            validate = true,
            lint = {
                cssConflict = "warning",
                invalidApply = "error",
                invalidScreen = "error",
                invalidVariant = "error",
                invalidConfigPath = "error",
                invalidTailwindDirective = "error",
                recommendedVariantOrder = "warning",
            },
            classAttributes = { "class", "className", "class:list", "classList", "ngClass" },
        },
    },
}
