return {
  {
    "olimorris/codecompanion.nvim",
    version = "*",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
    opts = {
      interactions = {
        cli = {
          opts = { auto_insert = true },
          agents = {
            claude_code = {
              cmd = "claude",
              args = {},
              resume_args = { "--continue" },
              description = "Claude Code CLI",
              provider = "terminal",
            },
            codex = {
              cmd = "codex",
              args = {},
              resume_args = { "resume", "--last" },
              description = "OpenAI Codex CLI",
              provider = "terminal",
            },
          },
        },
      },
      display = { chat = { window = { layout = "vertical", width = 0.36, border = "rounded" } }, cli = { window = { layout = "vertical", width = 0.4, height = 0.8, border = "rounded" } } },
    },
  },
}
