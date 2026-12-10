-- lsp/sqlls.lua
-- SQL Language Server configuration
return {
    cmd = { "sql-language-server", "up", "--method", "stdio" },
    filetypes = { "sql", "mysql", "plsql" },
    root_markers = { ".sqllsrc.json", ".git" },
}
