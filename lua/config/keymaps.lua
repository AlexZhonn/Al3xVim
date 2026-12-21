local map = vim.keymap.set
local opts = { silent = true, noremap = true }

-- Keep familiar Vim motions and add only leader-based workspace actions.
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>confirm q<cr>", { desc = "Quit" })
map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "File explorer" })
map("n", "<leader>o", "<cmd>Neotree focus<cr>", { desc = "Focus file explorer" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Search in project" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help" })
map("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "LazyGit" })
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics" })

-- Agent windows: CodeCompanion embeds the real Claude/Codex CLI sessions.
map("n", "<leader>ac", function()
  require("codecompanion").cli({ agent = "claude_code" })
end, { desc = "Open Claude Code" })
map("n", "<leader>ad", function()
  require("codecompanion").cli({ agent = "codex" })
end, { desc = "Open Codex" })
map("n", "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "Toggle AI chat" })

map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })
map("n", "<leader>bn", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bp", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Leave terminal mode" })
