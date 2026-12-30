return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  opts = {
    formatters_by_ft = {
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      css = { "prettier" },
      html = { "prettier" },
      json = { "prettier" },
      jsonc = { "prettier" },
      markdown = { "prettier" },
      yaml = { "prettier" },
      graphql = { "prettier" },
      liquid = { "prettier" },
      lua = { "stylua" },
      go = { "goimports", "gofumpt", "golines" },
      python = { "ruff_organize_imports", "ruff_fix", "ruff_format" },
      rust = { "rustfmt" },
      nix = { "nixfmt" },
    },
    format_on_save = {
      lsp_format = "fallback",
      async = false,
      timeout_ms = 1000,
    },
  },
  keys = {
    {
      "<leader>gf",
      function()
        require("conform").format({ lsp_format = "fallback", async = false, timeout_ms = 1000 })
      end,
      desc = "Format file",
    },
  },
}
