# AI Agent Instructions for `mariovictorrs/dotfiles`

## Source of truth

- Treat the current repository state as authoritative. This file is a navigation aid, not a complete or permanent inventory.
- Before changing an existing tool, package, API, plugin, Nix option, or documented workflow, verify the current version in the relevant manifest, lock file, source, or official documentation.
- Do not repeat or preserve stale instructions, paths, commands, or version assumptions found in prose, comments, or another agent file. If repository evidence and documentation disagree, investigate before editing and update the directly relevant documentation.
- External package and framework behavior may change. Prefer official/current documentation and local pinned versions (`flake.lock`, `lazy-lock.json`, `Brewfile`) over memory or old examples.
- Check nearby files before acting: `README.md`, `hosts/README.md`, the owning module, and the relevant skill or plugin file can contain details this file omits.

## Repository-local skills

Skills live in `.agents/skills/<skill-name>/SKILL.md`. Discover the available skills with the repository contents rather than relying on this list:

| Skill | Use it for |
| --- | --- |
| `git-commit` | Creating one or more conventional Git commits |
| `nix-temporary-tools` | Running a temporary CLI tool on NixOS without changing the system |
| `ponytail` | Keeping a coding change small and complete |
| `ponytail-review` | Reviewing a diff or the last commit for correctness and over-engineering |
| `refactor` | Improving structure while preserving behavior |

Before starting a task that matches a skill, read that skill's `SKILL.md` and follow it. Repository-specific instructions in this file take precedence when there is a conflict.

## Build, test, and lint commands

This repository does not define a conventional app build/test pipeline (no `package.json`, `Makefile`, CI workflow, or dedicated test suite). Use these commands for the workflows that exist:

| Purpose | Command |
| --- | --- |
| Apply dotfiles symlinks (from `$HOME`, as described in `README.md`) | `stow dotfiles` |
| Rebuild active NixOS host from this flake | `sudo nixos-rebuild switch --flake .#yoga` |
| Build-only NixOS host check (single target) | `sudo nixos-rebuild build --flake .#yoga` |
| Update flake inputs | `sudo nix flake update` |
| Lint Nix files | `statix check hosts` |
| Format Nix files | `nixfmt hosts/**/*.nix` |
| Format Lua files using repo config | `stylua .config/nvim/lua` |
| Install macOS Neovim tools from the Brewfile | `brew bundle --file Brewfile` |

Single-target equivalent to a “single test”: run `sudo nixos-rebuild build --flake .#yoga` to validate only the `yoga` host configuration without switching the system.

## High-level architecture

This repo combines three layers:

1. **Dotfiles layer (GNU Stow-managed):** root-level dotfiles (for example `.zshrc`, `.wezterm.lua`, `.config/*`) are the primary user environment and are intended to be symlinked into `$HOME`.
2. **NixOS host layer (`hosts/` + `flake.nix`):** `flake.nix` exposes host entries under `nixosConfigurations`; `hosts/yoga/configuration.nix` composes reusable modules from `hosts/modules/` plus hardware config.
3. **Machine bootstrap inputs:** macOS package setup is declared in `Brewfile`; Linux/NixOS system setup is declared in `hosts/` and `flake.nix`. Do not assume there are OS installer scripts unless they exist in the current repository.

For Neovim specifically, config is modularized under `.config/nvim/lua/mario`:

- `init.lua` loads `mario.core`, `mario.lazy`, and `mario.custom`
- `mario/plugins/*.lua` contains one plugin spec per file (Lazy.nvim pattern)
- LSP/formatter/linter behavior is split between `core/*` and plugin specs (`lsp_config.lua`, `conform.lua`, `linting.lua`)

## Key repository conventions

1. **Keep NixOS host config modular:** host files in `hosts/<hostname>/configuration.nix` should mostly compose `hosts/modules/*.nix` modules rather than inlining large blocks.
2. **Treat `.stow-local-ignore` as part of the architecture:** files and directories listed there (including `hosts/`, `flake.nix`, and `flake.lock`) are intentionally excluded from symlink management.
3. **Prefer declaring editor/dev tooling in Nix modules first:** Neovim tooling is system-provisioned in `hosts/modules/packages-nvim.nix`, while Mason in Neovim only installs tools missing from `PATH`.
4. **Follow existing Neovim module boundaries:** global options/keymaps/autocmds live in `mario/core/*`; plugin-specific setup stays in `mario/plugins/*`; custom UX helpers stay in `mario/custom/*`.
