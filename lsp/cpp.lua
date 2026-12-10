-- lsp/cpp.lua
-- C++23-first clangd LSP config (respects 4-space indentation from core/options.lua)
return {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--header-insertion-decorators=0",
        "--completion-style=detailed",
        "--function-arg-placeholders=1",
        "--pch-storage=memory",
        "--fallback-style={BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never, Standard: c++23}",
        "--query-driver=/usr/bin/g++,/usr/bin/clang++,/usr/bin/gcc,/usr/bin/clang",
    },
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
    root_markers = {
        "compile_commands.json",
        "compile_flags.txt",
        ".clangd",
        ".clang-format",
        "CMakeLists.txt",
        ".git",
    },
    init_options = {
        usePlaceholders = true,
        completeUnimported = true,
        clangdFileStatus = true,
    },
    capabilities = {
        offsetEncoding = { "utf-16" },
        textDocument = {
            completion = {
                editsNearCursor = true,
            },
            semanticTokens = {
                dynamicRegistration = true,
            },
            foldingRange = {
                dynamicRegistration = true,
                lineFoldingOnly = true,
            },
        },
        workspace = {
            didChangeWatchedFiles = {
                dynamicRegistration = true,
            },
        },
    },
}
