<h1 align="center">⚡ Al3xVim</h1>

<p align="center">
  A colorful, AI-powered Neovim workspace with Vim at its core.
</p>

<p align="center">
  <img src="assets/portrait.png" width="280" alt="Alex's ASCII portrait from the Al3xVim dashboard" />
</p>

<p align="center">
  Neovim · Lua · Catppuccin · Claude Code · Codex
</p>

## ✨ Features

- A familiar VS Code-style workflow with a left-hand file explorer, editor buffers, and an optional right-hand AI agent panel.
- Claude Code and OpenAI Codex available from Neovim through their interactive CLIs.
- A customized Catppuccin Mocha palette with pastel accents, a responsive ASCII startup portrait, and colorful UI elements.
- Language server support, completion, syntax highlighting, formatting, and diagnostics.
- Project-wide search, Git status indicators, and an integrated LazyGit interface.
- Standard Vim motions alongside discoverable, Space-prefixed shortcuts.

## 🚀 Getting started

### Prerequisites

- Neovim 0.13 (the version used to develop this configuration)
- Git, a terminal with true-color support, and a Nerd Font for icons
- `ripgrep` for project-wide search and `make` for Telescope's native FZF extension
- Optional: LazyGit, language-specific formatters, and the authenticated `claude` and `codex` CLIs

### Try Al3xVim alongside your existing configuration

Clone into a separate configuration directory on macOS or Linux:

```bash
git clone https://github.com/AlexZhonn/Al3xVim.git "${XDG_CONFIG_HOME:-$HOME/.config}/al3xvim"
NVIM_APPNAME=al3xvim nvim
```

For a fresh Neovim installation, you can clone directly into `~/.config/nvim` instead and launch with `nvim`. Back up an existing configuration before replacing it.

On the first launch, `lazy.nvim` installs the configured plugins. Use `:Lazy` to inspect plugins and `:Mason` to manage language servers. `:checkhealth` helps diagnose missing dependencies.

## 🤖 AI agents

Al3xVim uses CodeCompanion's CLI integration to run the actual coding agents inside vertical Neovim terminal windows. Install and authenticate each agent separately, then verify that `claude` and `codex` are available on your `PATH`.

| Shortcut | Action |
| --- | --- |
| `Space a c` | Open Claude Code |
| `Space a d` | Open OpenAI Codex |
| `Space a a` | Toggle CodeCompanion chat (may require separate adapter configuration) |
| `Esc` | Leave terminal mode |

## ⌨️ Keybindings

The leader key is `Space`. Press it to discover available shortcuts through WhichKey.

| Shortcut | Action |
| --- | --- |
| `Space e` | Toggle file explorer |
| `Space o` | Focus file explorer |
| `Space f f` | Find files |
| `Space f g` | Search across the project |
| `Space f b` | Find open buffers |
| `Space f h` | Search Neovim help |
| `Ctrl-h/j/k/l` | Navigate between windows |
| `Space b n` / `Space b p` | Next / previous buffer |
| `Space b d` | Close buffer |
| `Space g g` | Open LazyGit |
| `Space x x` | Toggle diagnostics |
| `gd` / `gr` | Go to definition / references (with LSP) |
| `K` | Show documentation (with LSP) |
| `Space r n` | Rename symbol (with LSP) |
| `Space c a` | Code actions (with LSP) |
| `Space w` | Save file |
| `Space q` | Quit window |

## 🧩 Plugin highlights

| Area | Plugins |
| --- | --- |
| Appearance | Catppuccin, Alpha, Bufferline, Lualine, Rainbow Delimiters, Noice |
| Navigation | Neo-tree, Telescope, WhichKey |
| AI | CodeCompanion |
| Code intelligence | nvim-lspconfig, Mason, Blink.cmp, Treesitter |
| Formatting & diagnostics | Conform, Trouble |
| Git | Gitsigns, LazyGit |
| Plugin manager | lazy.nvim |

## 📂 Configuration layout

```text
Al3xVim/
├── init.lua
└── lua/
    ├── config/
    │   ├── dashboard_portrait.lua   # Responsive ASCII portrait
    │   ├── keymaps.lua              # Keyboard shortcuts
    │   ├── lazy.lua                 # Plugin manager bootstrap
    │   └── options.lua              # Core editor settings
    └── plugins/
        ├── ai.lua                   # Claude Code and Codex
        ├── editor.lua               # Explorer, search, Git and diagnostics
        ├── lsp.lua                  # LSP, completion and formatting
        └── ui.lua                   # Theme and dashboard
```

Built for everyday coding, tinkering, and the joy of making Neovim feel like home.
