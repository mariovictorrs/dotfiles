return {
  "neovim/nvim-lspconfig",
  lazy = false,
  dependencies = {
    "saghen/blink.cmp",
    {
      "folke/lazydev.nvim",
      opts = {
        library = {
          { path = "${3rd}/luv/library", words = { "vim%.uv" } },
        },
      },
    },
  },
  config = function()
    vim.lsp.config("*", {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })
    vim.lsp.enable({
      "lua_ls",
      "gopls",
      "eslint",
      "oxlint",
      "vtsls",
      "tailwindcss",
      "rust_analyzer",
      "zls",
      "dockerls",
      "docker_compose_language_service",
      "jsonls",
      "pyright",
      "nil_ls",
      "marksman",
      "golangci_lint_ls",
    })
  end,
}
