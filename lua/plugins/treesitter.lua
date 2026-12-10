-- lua/plugins/treesitter.lua
-- Configured for nvim-treesitter `main` branch (Neovim 0.11+ / 0.12+ native API)
return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ts = require("nvim-treesitter")
        ts.setup({})

        -- Enable native treesitter highlighting, folding, and indentation per buffer
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
            callback = function(ev)
                if vim.bo[ev.buf].buftype ~= "" then
                    return
                end
                if pcall(vim.treesitter.start, ev.buf) then
                    vim.wo[0].foldmethod = "expr"
                    vim.wo[0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
                    vim.wo[0].foldenable = false
                    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
