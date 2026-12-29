# Neovim development tools
# LSP servers, formatters, linters, and debuggers for various languages
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Nvim | Base
    tree-sitter
    imagemagick

    # Nvim | Lint
    statix
    nixfmt

    # Nvim | LSP - Language Servers
    nil
    lua-language-server
    gopls
    vtsls
    vscode-langservers-extracted
    tailwindcss-language-server
    rust-analyzer
    rustc
    cargo
    rustfmt
    zls
    dockerfile-language-server
    docker-compose-language-service
    pyright
    golangci-lint-langserver

    # Nvim | Formatters & Linters
    prettier
    oxlint
    hadolint
    mypy
    ruff
    gotools
    gofumpt
    golines
    gomodifytags
    impl
    golangci-lint
    stylua
    marksman

    # Nvim | Debuggers
    vscode-js-debug
  ];
}
