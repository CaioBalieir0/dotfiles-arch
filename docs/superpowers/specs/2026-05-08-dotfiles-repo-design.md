# Dotfiles Repository Design

## Objective

Create a minimal repository to store personal dotfiles for Arch Linux in a way that is useful both for the owner and for other people who want to reuse parts of the configuration.

The repository will not automate installation, package management, symlink creation, backups, or system bootstrap. It will only version configuration files and document where they should be placed manually.

## Scope

Included:
- Versioned configuration files
- A directory structure that mirrors the user's `$HOME`
- A short `README.md` explaining the purpose of the repository and how to manually copy files

Excluded:
- Install scripts
- Bootstrap scripts
- Package lists
- Automatic symlink management
- Automatic backup logic
- Post-install Arch setup steps

## Repository Structure

The repository should use a `dotfiles/` directory that mirrors the structure of the user's home directory.

Example structure:

```text
dotfiles-arch/
├── README.md
└── dotfiles/
    ├── .config/
    ├── .local/
    ├── .zshrc
    ├── .bashrc
    └── .tmux.conf
```

This structure keeps manual installation straightforward because each file or directory in the repository maps directly to its destination under `$HOME`.

## Manual Usage Model

The expected workflow is:

1. Copy current configuration files into `dotfiles/`, preserving their original paths relative to `$HOME`
2. Commit and version those files in the repository
3. When reusing the setup, open the repository and manually copy desired files into the matching paths in the target home directory

Examples:
- `dotfiles/.config/nvim` -> `~/.config/nvim`
- `dotfiles/.zshrc` -> `~/.zshrc`
- `dotfiles/.local/bin/some-script` -> `~/.local/bin/some-script`

## Documentation

The `README.md` should stay short and practical. It should cover:
- What the repository is for
- That it contains only configuration files
- That installation is manual
- A few path mapping examples
- A note warning users to install required programs themselves

## Content Rules

Only store files that are appropriate to version as reusable configuration.

Do not store:
- Secrets
- Private keys
- Access tokens
- Shell history
- Cache directories
- Machine-specific transient state unless intentionally desired

If a config contains machine-specific values, either exclude it or sanitize it before adding it to the repository.

## Validation

Success criteria:
- The repository is easy to understand by just browsing the tree
- `dotfiles/` mirrors `$HOME` paths clearly
- A user can manually copy files without needing helper scripts
- The `README.md` is enough to explain the manual installation approach

## Non-Goals

This repository is not intended to be:
- A full Arch bootstrap project
- A portable workstation provisioning system
- A package manager wrapper
- A dotfile deployment tool

The design intentionally favors simplicity over automation.
