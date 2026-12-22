return {
  {
    "neovim/nvim-lspconfig",
    lazy = false,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    dependencies = {
      "neovim/nvim-lspconfig",
      { "mason-org/mason.nvim", opts = { PATH = "append" } },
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
      local mr = require("mason-registry")

      -- Tools to install only if not already in PATH
      local tools = {
        "hadolint",
        "eslint_d",
        "prettier",
        { "js-debug-adapter", "js-debug" },
        "mypy",
        "ruff",
        "goimports",
        "gofumpt",
        "golines",
        "gomodifytags",
        "impl",
        "golangci-lint-langserver",
        "stylua",
        "marksman",
        { "tree-sitter-cli", "tree-sitter" },
        "nixfmt",
        "nil",
        "statix",
      }

      for _, tool in ipairs(tools) do
        local package = type(tool) == "table" and tool[1] or tool
        local executable = type(tool) == "table" and tool[2] or tool
        local p = mr.get_package(package)
        -- Only install if not already installed AND not found in system PATH
        if not p:is_installed() and vim.fn.executable(executable) == 0 then
          p:install()
        end
      end

      local servers = {
        lua_ls = "lua-language-server",
        gopls = "gopls",
        eslint = "vscode-eslint-language-server",
        vtsls = "vtsls",
        tailwindcss = "tailwindcss-language-server",
        rust_analyzer = "rust-analyzer",
        zls = "zls",
        dockerls = "docker-langserver",
        docker_compose_language_service = "docker-compose-langserver",
        vue_ls = "vue-language-server",
        jsonls = "vscode-json-language-server",
        pyright = "pyright-langserver",
        nil_ls = "nil",
        marksman = "marksman",
        golangci_lint_ls = "golangci-lint-langserver",
      }
      local missing = {}
      for server, executable in pairs(servers) do
        if vim.fn.executable(executable) == 0 then
          missing[#missing + 1] = server
        end
      end

      require("mason-lspconfig").setup({
        automatic_enable = true,
        ensure_installed = missing,
      })
      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },
}
