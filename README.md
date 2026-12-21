# Neovim workspace

This is a VS Code-like Neovim setup:

- `Space e`: toggle the left file explorer
- `Space ff` / `Space fg`: find files / search the project
- `Space ac`: open Claude Code
- `Space ad`: open Codex
- `Space aa`: toggle the AI chat window
- `Space gg`: open LazyGit
- `Ctrl-h/j/k/l`: move between panels

## Install

Use this directory as `~/.config/nvim` (or symlink it there), then launch `nvim`.
The first launch installs `lazy.nvim` and the configured plugins. Run `:Mason` to
install or inspect language servers. Claude Code and Codex must already be
installed and authenticated in your shell, for example `claude` and `codex` must
be on `$PATH`.

The setup uses CodeCompanion's CLI interaction so the AI panes run the actual
agent CLIs inside Neovim instead of pretending to be a separate chat backend.
