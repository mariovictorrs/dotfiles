# dotfiles

My personal dotfiles for NixOS configuration management.

## Installation

Clone this repo in the `$HOME` directory and run `stow` to symlink the dotfiles.

On macOS, install the Neovim tools with `brew bundle --file Brewfile`. The
optional Nix language server (`nil`), `statix`, Docker Compose language server,
and JavaScript debug adapter (`js-debug`) are not included in the Brewfile.
Where supported, install them with Nix (`nil`, `statix`,
`docker-compose-language-service`, and `vscode-js-debug`) to enable those features.

ESLint diagnostics use `eslint_d` and require ESLint and its configuration in the
project. The linter runs from the nearest ESLint configuration or `package.json`.
ESLint code actions and JSON language-server features are not configured.
Oxlint is enabled for projects that configure it. If both linters are enabled,
their overlapping rules can report duplicate diagnostics. TypeScript Oxlint
configs require the Node-based Oxlint package in the project.

Neovim uses DiffBandit for Git review: press `<leader>dv` to open the Changes
panel with working-tree changes and a diff preview, `<leader>dp` to open the
GitHub PR review workbench, or run
`:DiffBandit merge` in a conflicted buffer. PR reviews use an authenticated `gh`
CLI; comments and suggestions can be staged in the workbench and submitted with
`S`. The optional native core is not required; DiffBandit falls back to pure Lua.

## NixOS Hosts

See [`hosts/README.md`](./hosts/README.md) for information on configuring and adding new NixOS hosts using the modularized configuration system.

## Set Zsh as default shell

```shell
chsh -s $(which zsh)
```

---

### Sources/Inspirations

- Code folding for Nvim: https://essais.co/better-folding-in-neovim/
- Lots of snippets and configs: http://www.lazyvim.org/
- Arch config: https://github.com/basecamp/omarchy
- Sketchybar + aerospace: https://github.com/slashspace/dotfiles
- Sketchybar + aerospace: https://github.com/miksoyer/nix-darwin
- Nvim config: https://tduyng.com/series/neovim/
