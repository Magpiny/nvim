-- lua/plugins/autoformat.lua
return {
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },
        -- <leader>f format keymap is defined in lua/core/keymaps.lua
        opts = {
            notify_on_error = true,
            format_on_save = function(bufnr)
                local disable_filetypes = { elixir = true, zig = true }
                return {
                    timeout_ms = 500,
                    lsp_format = not disable_filetypes[vim.bo[bufnr].filetype] and "fallback" or "never",
                }
            end,
            formatters_by_ft = {
                lua             = { "stylua" },
                html            = { "prettierd", "prettier", stop_after_first = true },
                htmldjango      = { "djlint" },
                css             = { "prettierd", "prettier", stop_after_first = true },
                scss            = { "prettierd", "prettier", stop_after_first = true },
                less            = { "prettierd", "prettier", stop_after_first = true },
                javascript      = { "prettierd", "prettier", stop_after_first = true },
                javascriptreact = { "prettierd", "prettier", stop_after_first = true },
                typescript      = { "prettierd", "prettier", stop_after_first = true },
                typescriptreact = { "prettierd", "prettier", stop_after_first = true },
                json            = { "prettierd", "prettier", stop_after_first = true },
                jsonc           = { "prettierd", "prettier", stop_after_first = true },
                sql             = { "sql_formatter" },
                mysql           = { "sql_formatter" },
                plsql           = { "sql_formatter" },
                cpp             = { "clang_format" },
                c               = { "clang_format" },
                rust            = { "rustfmt", lsp_format = "fallback" },
                python          = { "ruff_format", "autopep8", stop_after_first = true },
            },
        },
    },
}
