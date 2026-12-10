-- lua/core/lsp.lua
-- WANJARE SAMUEL
-- Neovim 0.11+ / 0.12+ native LSP (configs auto-loaded from lsp/*.lua)

-- ── Capabilities ─────────────────────────────────────────────────────────────
local capabilities = vim.lsp.protocol.make_client_capabilities()

-- Native file watching (0.10+)
capabilities.workspace.didChangeWatchedFiles.dynamicRegistration = true

-- Fold capabilities (e.g. clangd)
capabilities.textDocument.foldingRange = {
    dynamicRegistration = true,
    lineFoldingOnly     = true,
}

-- Merge blink.cmp capabilities if available
local ok_blink, blink = pcall(require, "blink.cmp")
if ok_blink then
    capabilities = blink.get_lsp_capabilities(capabilities)
end

vim.lsp.config("*", { capabilities = capabilities })

-- ── Enable servers defined in lsp/*.lua ──────────────────────────────────────
-- Only enable servers whose executable is available to avoid health warnings.
local servers = {
    awk_ls                = "awk-language-server",
    basedpyright          = "basedpyright-langserver",
    bashls                = "bash-language-server",
    cmake                 = "neocmakelsp",
    cpp                   = "clangd",
    cssls                 = "vscode-css-language-server",
    djlsp                 = "djlsp",
    emmet_language_server = "emmet-language-server",
    eslint                = "vscode-eslint-language-server",
    html                  = "vscode-html-language-server",
    jinja_lsp             = "jinja-lsp",
    jsonls                = "vscode-json-language-server",
    lua                   = "lua-language-server",
    ruff                  = "ruff",
    rust                  = "rust-analyzer",
    sqlls                 = "sql-language-server",
    tailwindcss           = "tailwindcss-language-server",
    typescript            = "vtsls",
}

local enabled_servers = {}
for name, bin in pairs(servers) do
    if vim.fn.executable(bin) == 1 then
        table.insert(enabled_servers, name)
    end
end
vim.lsp.enable(enabled_servers)

-- ── Diagnostics ──────────────────────────────────────────────────────────────
vim.diagnostic.config({
    virtual_text = { current_line = true },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN]  = "",
            [vim.diagnostic.severity.INFO]  = "",
            [vim.diagnostic.severity.HINT]  = "",
        },
    },
    underline        = true,
    update_in_insert = false,
    severity_sort    = true,
    float            = { border = "rounded", source = true },
})
