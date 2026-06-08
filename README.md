# BigMikeM's Dotfiles

A CachyOS-focused dotfiles repository for automating and maintaining a consistent development workstation with fish, modern CLI tooling, and Neovim.

> Note: This repository was originally forked from denysdovhan/dotfiles and heavily customized.

## Features

- Automated installation for fresh CachyOS systems
- One-command update workflow for system and dev tooling
- Fish-first shell environment with modern tool integrations
- Rust CLI stack (fd, ripgrep, bat, lsd, and more)
- Idempotent bootstrap and update scripts with dry-run support
- Hybrid package strategy: pacman, Cargo, npm, uv, Flatpak

## Quick Start

```bash
git clone https://github.com/BigMikeM/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install
# or choose how existing files are handled:
./install --backup-existing
./install --overwrite-existing
./scripts/bootstrap
```

## Updating

```bash
~/.dotfiles/scripts/update
```

## Included Tooling

- Editor: Neovim with AstroNvim template flow
- Shell: fish
- Terminal: Ghostty config
- File manager: Ranger
- Git: gh CLI + gitui + custom git helpers
- Languages and package managers:
  - Rust via rustup
  - Node.js via fnm
  - Python tools via uv
  - Go (optional)

## Repository Layout

```text
.dotfiles/
├── install
├── install.conf.yaml
├── bin/
├── scripts/
│   ├── bootstrap
│   ├── update
│   ├── utils
│   ├── package_list
│   └── check-docs
├── home/
│   ├── config/
│   │   ├── fish/
│   │   ├── nvim/
│   │   ├── ranger/
│   │   ├── ghostty/
│   │   └── starship/
│   └── legacy/zsh/
├── lib/
│   └── legacy/zsh/
└── dotbot/
```

## Bootstrap Usage

```bash
./scripts/bootstrap
./scripts/bootstrap --yes
./scripts/bootstrap --dry-run
./scripts/bootstrap --backup-existing
./scripts/bootstrap --overwrite-existing
./scripts/bootstrap --skip-go --skip-astronvim
./scripts/bootstrap --help
```

Bootstrap order:

1. System packages via pacman
2. Rust toolchain and Cargo packages
3. uv and Python CLI tools
4. Optional Neovim AppImage and AstroNvim setup
5. Optional fnm/Node.js and npm global packages
6. Optional Go installation
7. Set fish as default shell

When existing files are detected, installation and bootstrap can either back up
or overwrite paths. In unattended mode, backup behavior is used by default.

## Update Usage

```bash
./scripts/update
./scripts/update --skip-system
./scripts/update --skip-node
./scripts/update --skip-rust
./scripts/update --backup
./scripts/update --dry-run
```

Update coverage:

- Dotfiles git pull + install refresh
- System packages via pacman or paru
- Flatpak apps
- Rust toolchain and Cargo packages
- Node.js versions + npm global packages
- uv and uv-managed Python tools

## Fish Configuration

Primary shell config is managed in:

- ~/.config/fish/config.fish

It initializes starship, zoxide, atuin, and fnm (when installed), and defines aliases and abbreviations for day-to-day workflows.

## Support Matrix

- Supported OS: CachyOS only
- Supported shell: fish only

Running bootstrap on unsupported distributions will fail fast with a clear error.

## Validation

After major changes, run:

```bash
./scripts/check-docs
```
