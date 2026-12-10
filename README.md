# Neovim Configuration

A modern, fast **Neovim 0.12+** configuration built around native `vim.lsp.config`, `lazy.nvim`, `blink.cmp`, and a transparent **Kanagawa Dragon** UI that preserves your terminal background.

## Highlights

- **C++23-first**: `clangd` configured for `-std=c++23` (recognizes `<print>` / `std::println()` out of the box), 4-space indentation, inlay hints, and `gdb` debugging.
- **Full-stack language support**:
  - **Python & Django**: `basedpyright`, `ruff`, `djlsp`, `djlint`, `debugpy` (with Django `runserver` preset)
  - **JS / TypeScript / ReactJS**: `vtsls`, `eslint`, `tailwindcss`, `emmet-language-server`, `prettierd`, `nvim-ts-autotag`, `nvim-highlight-colors`
  - **HTML5 & CSS3**: `html`, `cssls`, `emmet-language-server`, `prettierd`
  - **Rust**: `rust-analyzer` (with `clippy` & inlay hints), `rustfmt`, `codelldb`
  - **Lua**: `lua_ls`, `lazydev.nvim`, `stylua`
  - **SQL**: `sqlls`, `sql-formatter`, `vim-dadbod` + `vim-dadbod-ui` + `vim-dadbod-completion`
- **UI & Workflow**: Transparent `kanagawa-dragon`, rounded `barbar.nvim` tabs, hairline `lualine.nvim` with live date/time, `neo-tree`, `telescope`, `nvim-treesitter` (`main` branch), `conform.nvim`, `neogit` + `gitsigns`, `tagbar`, and `codesnap.nvim` (`~/Pictures/CodeSnippets`).

## Structure

```text
.
├── init.lua            # Entry point & lazy.nvim bootstrap
├── lsp/                # Native Neovim LSP server configs
└── lua/
    ├── core/           # options.lua, keymaps.lua, lsp.lua
    └── plugins/        # Modular lazy.nvim plugin specs
```

## Keybindings (`<Space>` Leader)

| Key | Action |
| :--- | :--- |
| `<leader>e` | Toggle Neo-tree explorer |
| `<F8>` | Toggle Tagbar outline |
| `<leader>ff` / `fg` / `fb` / `fh` | Telescope: files, live grep, buffers, help |
| `<leader>f` | Format buffer (`conform.nvim`) |
| `gd` / `gr` / `K` / `<leader>rn` / `<leader>ca` | LSP definition, references, hover, rename, code action |
| `<leader>ih` | Toggle LSP inlay hints |
| `[d` / `]d` / `<leader>d` | Diagnostics navigation & float |
| `<leader>gs` / `gb` / `gp` | Neogit status, git blame, preview hunk |
| `<leader>db` | Toggle SQL DBUI (`vim-dadbod-ui`) |
| `<F5>` / `<F1>`–`<F3>` / `<F7>` / `<leader>b` | Debug continue, step, toggle UI, breakpoint |
| `<leader>cc` / `<leader>cs` (Visual) | CodeSnap copy / save to `~/Pictures/CodeSnippets` |
| `<A-,>` / `<A-.>` / `<A-c>` | Previous / next / close buffer |
| `<C-t>` | Toggle floating terminal (`haunt.nvim`) |

## Requirements

- **Neovim** `>= 0.12`
- **Git**, **ripgrep (`rg`)**, **fd**, **Node.js / npm**, **Python 3**, **Rust / Cargo**
- **Nerd Font** (e.g. `CaskaydiaCove Nerd Font`) for icons
- **`tree-sitter-cli`** for compiling Treesitter parsers (`:TSUpdate`)
- **`universal-ctags`** (optional, for Tagbar)

## Setup

```bash
git clone https://github.com/Magpiny/nvim.git ~/.config/nvim
nvim
```

Plugins install automatically via `lazy.nvim` and language servers via `:Mason`.
