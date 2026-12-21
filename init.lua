-- VS Code-like Neovim configuration.
-- This file is intentionally small; plugin specs live in lua/plugins/.
-- Keep this repo directly runnable as well as usable from ~/.config/nvim.
vim.opt.rtp:prepend(vim.fn.fnamemodify(vim.env.MYVIMRC, ":h"))
require("config.options")
require("config.keymaps")
require("config.lazy")
