-- lua/core/keymaps.lua
-- Centralized Keybindings Configuration
-- Standardised on vim.keymap.set with Neovim 0.11+ / 0.12+ conventions

local map = vim.keymap.set

-- ── General ──────────────────────────────────────────────────────────────────
map("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- ── File Explorer (Neo-tree) ─────────────────────────────────────────────────
map("n", "<leader>e", "<CMD>Neotree toggle<CR>", { desc = "Explorer: Toggle" })

-- ── Tagbar ───────────────────────────────────────────────────────────────────
map("n", "<F8>", "<cmd>TagbarToggle<CR>", { desc = "Tagbar: Toggle" })

-- ── Database / SQL (Dadbod UI) ───────────────────────────────────────────────
map("n", "<leader>db", "<cmd>DBUIToggle<CR>", { desc = "SQL: Toggle DBUI" })

-- ── Terminal (Haunt) ─────────────────────────────────────────────────────────
map("n", "<C-t>", "<cmd>HauntTerm -t magpiny<CR>", { desc = "Terminal: Open haunt" })

-- ── Telescope ────────────────────────────────────────────────────────────────
map("n", "<leader>ff", function() require("telescope.builtin").find_files() end, { desc = "Telescope: Find files" })
map("n", "<leader>fg", function() require("telescope.builtin").live_grep() end, { desc = "Telescope: Live grep" })
map("n", "<leader>fb", function() require("telescope.builtin").buffers() end, { desc = "Telescope: Buffers" })
map("n", "<leader>fh", function() require("telescope.builtin").help_tags() end, { desc = "Telescope: Help tags" })

-- ── Code Formatting (Conform) ────────────────────────────────────────────────
map({ "n", "v" }, "<leader>f", function()
    require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })

-- ── Code Screenshots (CodeSnap) ──────────────────────────────────────────────
map("x", "<leader>cc", "<cmd>CodeSnap<cr>", { desc = "CodeSnap: Copy snippet to clipboard" })
map("x", "<leader>cs", "<cmd>CodeSnapSave<cr>", { desc = "CodeSnap: Save snippet to disk" })

-- ── Debugging (nvim-dap & dap-ui) ────────────────────────────────────────────
map("n", "<F5>", function() require("dap").continue() end, { desc = "Debug: Start/Continue" })
map("n", "<F1>", function() require("dap").step_into() end, { desc = "Debug: Step Into" })
map("n", "<F2>", function() require("dap").step_over() end, { desc = "Debug: Step Over" })
map("n", "<F3>", function() require("dap").step_out() end, { desc = "Debug: Step Out" })
map("n", "<leader>b", function() require("dap").toggle_breakpoint() end, { desc = "Debug: Toggle Breakpoint" })
map("n", "<leader>B", function()
    require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Debug: Set Breakpoint" })
map("n", "<F7>", function() require("dapui").toggle() end, { desc = "Debug: Toggle UI" })

-- ── Git (Neogit, GitBlame, Gitsigns) ─────────────────────────────────────────
map("n", "<leader>gs", "<cmd>Neogit<CR>", { desc = "Git: Status (Neogit)" })
map("n", "<leader>gb", "<cmd>GitBlameToggle<CR>", { desc = "Git: Toggle blame" })
map("n", "<leader>gp", function()
    local ok, gs = pcall(require, "gitsigns")
    if ok then gs.preview_hunk() end
end, { desc = "Git: Preview hunk" })

-- ── Diagnostics (Neovim 0.11+ native jump API) ───────────────────────────────
map("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Diagnostic: Previous" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, { desc = "Diagnostic: Next" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Diagnostic: Line diagnostics" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostic: Quickfix list" })

-- ── Barbar buffer navigation ──────────────────────────────────────────────────
map("n", "<A-,>", "<Cmd>BufferPrevious<CR>", { desc = "Buffer: Previous", silent = true })
map("n", "<A-.>", "<Cmd>BufferNext<CR>", { desc = "Buffer: Next", silent = true })
map("n", "<A-<>", "<Cmd>BufferMovePrevious<CR>", { desc = "Buffer: Move left", silent = true })
map("n", "<A->>", "<Cmd>BufferMoveNext<CR>", { desc = "Buffer: Move right", silent = true })
map("n", "<A-1>", "<Cmd>BufferGoto 1<CR>", { desc = "Buffer: Goto 1", silent = true })
map("n", "<A-2>", "<Cmd>BufferGoto 2<CR>", { desc = "Buffer: Goto 2", silent = true })
map("n", "<A-3>", "<Cmd>BufferGoto 3<CR>", { desc = "Buffer: Goto 3", silent = true })
map("n", "<A-4>", "<Cmd>BufferGoto 4<CR>", { desc = "Buffer: Goto 4", silent = true })
map("n", "<A-5>", "<Cmd>BufferGoto 5<CR>", { desc = "Buffer: Goto 5", silent = true })
map("n", "<A-6>", "<Cmd>BufferGoto 6<CR>", { desc = "Buffer: Goto 6", silent = true })
map("n", "<A-7>", "<Cmd>BufferGoto 7<CR>", { desc = "Buffer: Goto 7", silent = true })
map("n", "<A-8>", "<Cmd>BufferGoto 8<CR>", { desc = "Buffer: Goto 8", silent = true })
map("n", "<A-9>", "<Cmd>BufferGoto 9<CR>", { desc = "Buffer: Goto 9", silent = true })
map("n", "<A-0>", "<Cmd>BufferLast<CR>", { desc = "Buffer: Last", silent = true })
map("n", "<A-p>", "<Cmd>BufferPin<CR>", { desc = "Buffer: Pin/unpin", silent = true })
map("n", "<A-c>", "<Cmd>BufferClose<CR>", { desc = "Buffer: Close", silent = true })
map("n", "<C-p>", "<Cmd>BufferPick<CR>", { desc = "Buffer: Pick", silent = true })
map("n", "<Space>bb", "<Cmd>BufferOrderByBufferNumber<CR>", { desc = "Buffer: Sort by number", silent = true })
map("n", "<Space>bn", "<Cmd>BufferOrderByName<CR>", { desc = "Buffer: Sort by name", silent = true })
map("n", "<Space>bd", "<Cmd>BufferOrderByDirectory<CR>", { desc = "Buffer: Sort by directory", silent = true })
map("n", "<Space>bl", "<Cmd>BufferOrderByLanguage<CR>", { desc = "Buffer: Sort by language", silent = true })
map("n", "<Space>bw", "<Cmd>BufferOrderByWindowNumber<CR>", { desc = "Buffer: Sort by window", silent = true })

-- ── LSP Keymaps (Buffer-local via LspAttach, 0.12+ buf key) ───────────────────
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then return end
        local buf = ev.buf

        -- In Neovim 0.12+, "buffer" was renamed to "buf" in keymap options
        local bmap = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buf = buf, desc = desc, silent = true })
        end

        -- Navigation
        bmap("n", "gd", vim.lsp.buf.definition, "LSP: Definition")
        bmap("n", "gD", vim.lsp.buf.declaration, "LSP: Declaration")
        bmap("n", "gi", vim.lsp.buf.implementation, "LSP: Implementation")
        bmap("n", "go", vim.lsp.buf.type_definition, "LSP: Type definition")
        bmap("n", "gr", vim.lsp.buf.references, "LSP: References")
        bmap("n", "K", vim.lsp.buf.hover, "LSP: Hover")

        -- Actions
        bmap("n", "<leader>rn", vim.lsp.buf.rename, "LSP: Rename")
        bmap({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "LSP: Code action")

        if client:supports_method("textDocument/signatureHelp") then
            bmap("i", "<C-k>", vim.lsp.buf.signature_help, "LSP: Signature help")
        end

        if client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = buf })
            bmap("n", "<leader>ih", function()
                local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = buf })
                vim.lsp.inlay_hint.enable(not enabled, { bufnr = buf })
            end, "LSP: Toggle inlay hints")
        end
    end,
})
