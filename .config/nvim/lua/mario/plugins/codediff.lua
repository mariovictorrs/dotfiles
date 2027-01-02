return {
  "esmuellert/codediff.nvim",
  cmd = "CodeDiff",
  opts = {
    explorer = {
      auto_open_on_cursor = true,
      view_mode = "tree",
      line_stats = { enabled = true },
      flatten_dirs = false,
    },
    diff = {
      compact = true,
      compact_context_lines = 8,
      compact_sync_folds = true,
    },
    history = {
      view_mode = "tree",
    },
  },
  keys = {
    { "<leader>dv", "<cmd>CodeDiff<cr>", desc = "Review changes" },
    { "<leader>dh", "<cmd>CodeDiff history %<cr>", desc = "Current file history" },
    { "<leader>gH", "<cmd>CodeDiff history<cr>", desc = "Repository history" },
    { "<leader>dm", "<cmd>CodeDiff merge %<cr>", desc = "Resolve merge conflict" },
  },
}
