return {
  "emrearmagan/atlas.nvim",
  cmd = "Atlas",
  dependencies = { "esmuellert/codediff.nvim" },
  opts = {
    providers = {
      github = {},
    },
    pulls = {
      diff = { open_cmd = "CodeDiff" },
    },
  },
  keys = {
    { "<leader>dp", "<cmd>Atlas review<cr>", desc = "Review GitHub PRs" },
  },
}
