# Neovim Configuration

A modern, transparent Neovim (`v0.12+`) setup managed with `lazy.nvim`, built around a clean UI, native LSP + `blink.cmp` completion, and GitHub Copilot integration.

[assets/dashboard.png]

## Highlights

- **Plugin Manager:** `lazy.nvim`
- **UI & Aesthetics:**
  - `catppuccin/nvim` (Mocha, transparent background) with quick theme switching (`tokyonight`, `gruvbox`, `kanagawa`)
  - `snacks.nvim` (dashboard, indent guides, notifier, statuscolumn)
  - `noice.nvim`, `lualine.nvim`, `incline.nvim`, and `render-markdown.nvim`
- **LSP, Completion & Formatting:**
  - `nvim-lspconfig` + `mason.nvim` + `mason-lspconfig.nvim` (`lua_ls`, `pyright`, `bashls`, `jsonls`, `yamlls`)
  - `blink.cmp` + `friendly-snippets` + `lazydev.nvim`
  - `conform.nvim` (`stylua`, `black`, `isort`, `prettier`, `shfmt`)
- **Navigation & Syntax:** `telescope.nvim` (`fzf-native`), `nvim-treesitter`, `gitsigns.nvim`
- **AI Assistant:** `github/copilot.vim` (inline suggestions) + `CopilotC-Nvim/CopilotChat.nvim`

## Keymaps

| Keymap | Mode | Action |
| :--- | :--- | :--- |
| `<leader>cc` | `n` / `v` | Toggle Copilot Chat (`CopilotChatToggle`) |
| `<C-l>` | `i` | Accept Copilot inline suggestion |
| `<leader>ct` | `n` | Change Colorscheme |
| `<leader>cf` | `n` / `v` | Format Buffer |
| `<leader>ca` | `n` | Code Action |
| `gd` / `gr` / `gI` | `n` | Go to Definition / References / Implementation |
| `K` / `<leader>rn` | `n` | Hover Docs / Rename Symbol |

## Copilot Setup

Run `:Copilot auth` inside Neovim to sign in with your GitHub account.
