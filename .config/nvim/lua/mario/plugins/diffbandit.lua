return {
  "CoreyKaylor/diffbandit.nvim",
  cmd = "DiffBandit",
  opts = {
    git = {
      panel = { width = 32 },
    },
  },
  keys = {
    { "<leader>dv", "<cmd>DiffBandit commit<cr>", desc = "Review changes" },
    { "<leader>dh", "<cmd>DiffBandit menu<cr>", desc = "Git workflow menu" },
    { "<leader>gH", "<cmd>DiffBandit log<cr>", desc = "Repository history" },
    { "<leader>dp", "<cmd>DiffBandit pr<cr>", desc = "Review GitHub PRs" },
    { "<leader>dm", "<cmd>DiffBandit merge<cr>", desc = "Resolve merge conflict" },
  },
}
