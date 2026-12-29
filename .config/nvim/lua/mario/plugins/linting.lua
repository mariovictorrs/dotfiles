local function lint_current_buffer()
  local lint = require("lint")
  local linters = lint.linters_by_ft[vim.bo.filetype] or {}
  local cwd
  if vim.tbl_contains(linters, "eslint_d") then
    cwd = vim.fs.root(0, {
      {
        "eslint.config.js",
        "eslint.config.mjs",
        "eslint.config.cjs",
        "eslint.config.ts",
        "eslint.config.mts",
        "eslint.config.cts",
        ".eslintrc",
        ".eslintrc.js",
        ".eslintrc.cjs",
        ".eslintrc.yaml",
        ".eslintrc.yml",
        ".eslintrc.json",
        "package.json",
      },
    })
  end
  if not cwd or cwd == vim.fn.getcwd() then
    lint.try_lint()
    return
  end

  -- Keep nvim-lint from changing the editor's global, tab, or window directory.
  local previous = vim.fn.haslocaldir(-1, -1, 0) == 1 and vim.fn.getcwd(-1, -1, 0) or nil
  vim.cmd.bcd({ args = { cwd }, mods = { noautocmd = true } })
  local ok, err = pcall(lint.try_lint)
  vim.cmd.bcd({ args = previous and { previous } or {}, bang = not previous, mods = { noautocmd = true } })
  if not ok then
    error(err)
  end
end

return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  opts = {},
  config = function()
    require("lint").linters_by_ft = {
      dockerfile = { "hadolint" },
      javascript = { "eslint_d" },
      typescript = { "eslint_d" },
      javascriptreact = { "eslint_d" },
      typescriptreact = { "eslint_d" },
      svelte = { "eslint_d" },
      python = { "ruff" },
      nix = { "statix" },
    }

    vim.api.nvim_create_autocmd({ "BufWritePost", "FileType", "InsertLeave" }, {
      group = vim.api.nvim_create_augroup("NvimLint", { clear = true }),
      callback = lint_current_buffer,
    })
  end,
  keys = {
    {
      "<leader>cl",
      lint_current_buffer,
      desc = "Trigger linting for current file",
    },
  },
}
