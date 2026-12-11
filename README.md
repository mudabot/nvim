# Neovim Configuration

A modern, transparent Neovim (`v0.12+`) configuration managed with `lazy.nvim`, featuring a custom UI, native LSP + `blink.cmp` completion, `conform.nvim` formatting, and GitHub Copilot integration.

## Preview

![Preview](assets/dashboard.png)

## Linux Dependencies

- **Neovim `v0.12+`** (required by `snacks.nvim`, `noice.nvim`, and native `vim.lsp.config`)
- **Build & Search Tools:** `git`, `curl`, `make`, `gcc`, `unzip`, `ripgrep`, `fd`
- **Language Runtimes (for Mason LSPs & formatters):** `nodejs`, `npm`, `python3` (with `pip`/`venv`)
- **Terminal Font:** Any [Nerd Font](https://www.nerdfonts.com/) (used for statusline, dashboard, and file icons)


### Install Dependencies

**Ubuntu / Debian:**
```bash
sudo apt update
sudo apt install -y git curl make gcc unzip ripgrep fd-find nodejs npm python3 python3-pip python3-venv
```

**Arch Linux:**
```bash
sudo pacman -S --needed neovim git curl make gcc unzip ripgrep fd nodejs npm python python-pip
```

**Fedora:**
```bash
sudo dnf install -y neovim git curl make gcc unzip ripgrep fd-find nodejs npm python3 python3-pip
```

*(On Ubuntu/Debian, install Neovim `v0.12+` from the Neovim releases page if your distro package is older.)*

## Setup on Linux

1. Back up any existing config:
   ```bash
   [ -d ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak.$(date +%s)
   ```
2. Clone this repository:
   ```bash
   git clone [https://github.com/mudabot/nvim.git](https://github.com/mudabot/nvim.git) ~/.config/nvim
   ```
3. Install plugins & Mason tools:
   ```bash
   nvim --headless "+Lazy! sync" +qa
   ```
4. Launch Neovim and sign in to Copilot:
   ```bash
   nvim
   ```
   Inside Neovim, run `:Copilot auth` to link your GitHub account.

## Plugins & Highlights

- **Plugin Manager:** `lazy.nvim`
- **UI & Aesthetics:** `catppuccin/nvim` (Mocha, transparent background), `tokyonight.nvim`, `gruvbox.nvim`, `kanagawa.nvim`, `snacks.nvim`, `noice.nvim`, `lualine.nvim`, `incline.nvim`, `render-markdown.nvim`
- **LSP, Completion & Formatting:** `nvim-lspconfig`, `mason.nvim`, `mason-lspconfig.nvim` (`lua_ls`, `pyright`, `bashls`, `jsonls`, `yamlls`), `blink.cmp`, `friendly-snippets`, `lazydev.nvim`, `conform.nvim` (`stylua`, `black`, `isort`, `prettier`, `shfmt`)
- **Navigation & Git:** `telescope.nvim` (`telescope-fzf-native.nvim`), `nvim-treesitter`, `gitsigns.nvim`
- **AI Assistant:** `github/copilot.vim` + `CopilotC-Nvim/CopilotChat.nvim`

## Keymaps

| Keymap | Mode | Action |
| --- | --- | --- |
| `<leader>cc` | `n` / `v` | Toggle Copilot Chat (`CopilotChatToggle`) |
| `<C-l>` | `i` | Accept Copilot inline suggestion |
| `<leader>ct` | `n` | Change Colorscheme |
| `<leader>cf` | `n` / `v` | Format Buffer |
| `<leader>ca` | `n` | Code Action |
| `gd` / `gr` / `gI` | `n` | Go to Definition / References / Implementation |
| `K` / `<leader>rn` | `n` | Hover Docs / Rename Symbol |
