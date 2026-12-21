return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = false,
        term_colors = true,
        color_overrides = {
          mocha = {
            rosewater = "#ffb7d5", flamingo = "#ff9fba", pink = "#ff8bd1", mauve = "#cba6f7",
            red = "#ff6b8a", maroon = "#ff7eb6", peach = "#ffb86c", yellow = "#ffe08a",
            green = "#a8e6a3", teal = "#7de2d1", sky = "#8be9fd", sapphire = "#74c7ec",
            blue = "#82aaff", lavender = "#b4befe", text = "#f8f8f2", subtext1 = "#d6d6e7",
            base = "#211b2d", mantle = "#29223a", crust = "#171321",
          },
        },
        integrations = { neo_tree = true, telescope = true, treesitter = true, gitsigns = true, native_lsp = { enabled = true }, alpha = true, noice = true },
      })
      vim.cmd.colorscheme("catppuccin")
      local hl = vim.api.nvim_set_hl
      hl(0, "Normal", { bg = "#211b2d" })
      hl(0, "CursorLine", { bg = "#2d2540" })
      hl(0, "NeoTreeDirectoryIcon", { fg = "#ffe08a" })
      hl(0, "NeoTreeDirectoryName", { fg = "#8be9fd", bold = true })
      hl(0, "FloatBorder", { fg = "#ff8bd1", bg = "#211b2d" })
      hl(0, "WinSeparator", { fg = "#5b4a78" })
    end,
  },
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = { options = { theme = "catppuccin", globalstatus = true, component_separators = { left = "", right = "" }, section_separators = { left = "", right = "" } }, sections = { lualine_a = { { "mode", fmt = function(s) return "󰄛 " .. s end } }, lualine_c = { { "filename", path = 1, color = { fg = "#8be9fd" } } }, lualine_x = { "encoding", "filetype", { "progress", color = { fg = "#ff8bd1" } } } } } },
  { "akinsho/bufferline.nvim", version = "*", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = { options = { mode = "buffers", separator_style = "slant", diagnostics = "nvim_lsp", offsets = { { filetype = "neo-tree", text = "Explorer", highlight = "Directory", separator = true } } } } },
  { "folke/which-key.nvim", event = "VeryLazy", opts = {} },
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      local portrait = require("config.dashboard_portrait")
      dashboard.section.header.val = portrait.for_window
      dashboard.section.header.opts.hl = "AlphaPortrait"

      local title = {
        type = "text",
        val = portrait.title,
        opts = { position = "center", hl = "AlphaHeader" },
      }
      dashboard.section.buttons.val = {
        dashboard.button("e", "󰈔  New file", ":ene <BAR> startinsert<CR>"),
        dashboard.button("f", "󰱼  Find file", ":Telescope find_files<CR>"),
        dashboard.button("g", "󰊢  Search project", ":Telescope live_grep<CR>"),
        dashboard.button("q", "󰅚  Quit", ":qa<CR>"),
      }
      dashboard.section.buttons.opts.spacing = 0
      dashboard.config.layout = {
        { type = "padding", val = portrait.top_padding },
        dashboard.section.header,
        { type = "padding", val = 1 },
        title,
        { type = "padding", val = 1 },
        dashboard.section.buttons,
      }
      vim.api.nvim_set_hl(0, "AlphaPortrait", { fg = "#f5e8d1" })
      vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#ff8bd1", bold = true })
      alpha.setup(dashboard.config)
    end,
  },
  { "HiPhish/rainbow-delimiters.nvim", event = { "BufReadPost", "BufNewFile" } },
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", event = { "BufReadPost", "BufNewFile" }, opts = { indent = { char = "▏", highlight = { "RainbowDelimiterRed", "RainbowDelimiterYellow", "RainbowDelimiterBlue", "RainbowDelimiterOrange", "RainbowDelimiterGreen", "RainbowDelimiterViolet", "RainbowDelimiterCyan" } }, scope = { enabled = false } } },
  { "rcarriga/nvim-notify", lazy = false, opts = { background_colour = "#211b2d", render = "wrapped-compact", stages = "fade_in_slide_out", timeout = 2200, max_width = 55 } },
  { "folke/noice.nvim", event = "VeryLazy", dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" }, opts = { presets = { bottom_search = true, command_palette = true, long_message_to_split = true, inc_rename = true, lsp_doc_border = true } } },
}
