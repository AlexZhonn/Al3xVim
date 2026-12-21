return {
  { "nvim-neo-tree/neo-tree.nvim", branch = "v3.x", cmd = "Neotree", dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "nvim-tree/nvim-web-devicons" }, opts = { close_if_last_window = true, filesystem = { filtered_items = { hide_dotfiles = false, hide_gitignored = false } }, window = { width = 32 }, buffers = { follow_current_file = { enabled = true } } } },
  { "nvim-telescope/telescope.nvim", branch = "0.1.x", cmd = "Telescope", dependencies = { "nvim-lua/plenary.nvim", { "nvim-telescope/telescope-fzf-native.nvim", build = "make" } }, opts = { defaults = { layout_strategy = "horizontal", layout_config = { width = 0.88, height = 0.82, preview_width = 0.5 }, sorting_strategy = "ascending", prompt_prefix = "    " } }, config = function(_, opts) require("telescope").setup(opts); require("telescope").load_extension("fzf") end },
  { "folke/trouble.nvim", cmd = "Trouble", opts = { focus = true, auto_close = true } },
  { "lewis6991/gitsigns.nvim", event = "BufReadPre", opts = {} },
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate", event = { "BufReadPost", "BufNewFile" }, opts = { ensure_installed = { "bash", "css", "go", "html", "javascript", "json", "lua", "markdown", "python", "rust", "tsx", "typescript", "vim", "yaml" }, highlight = { enable = true }, indent = { enable = true } } },
  { "kdheepak/lazygit.nvim", cmd = "LazyGit", dependencies = { "nvim-lua/plenary.nvim" } },
}
