# Dotfiles Repository Initialization Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create a minimal dotfiles repository that stores only reusable configuration files in a `dotfiles/` tree mirroring `$HOME`, plus a short manual-use `README.md`.

**Architecture:** The repository stays intentionally simple: one top-level `README.md` for human guidance, one `dotfiles/` directory for versioned configs, and no install scripts, package manifests, or automation. The initial implementation should scaffold the repository so configs can be added incrementally without changing the structure later.

**Tech Stack:** Markdown, filesystem directories

---

## File Structure

Files and directories to create or modify:

- Create: `README.md`
- Create: `dotfiles/.config/`
- Create: `dotfiles/.local/`
- Create: `dotfiles/.gitkeep`
- Create: `dotfiles/.config/.gitkeep`
- Create: `dotfiles/.local/.gitkeep`

### Task 1: Create minimal repository scaffold

**Files:**
- Create: `dotfiles/.gitkeep`
- Create: `dotfiles/.config/.gitkeep`
- Create: `dotfiles/.local/.gitkeep`

- [ ] **Step 1: Verify the repository root is still empty except for docs**

Run: `rg --files .`
Expected: only the spec file exists under `docs/` before scaffolding starts

- [ ] **Step 2: Create the directory scaffold**

Create these filesystem paths:

```text
dotfiles/
dotfiles/.config/
dotfiles/.local/
```

- [ ] **Step 3: Add placeholder files so empty directories are versioned**

Create these empty files:

```text
dotfiles/.gitkeep
dotfiles/.config/.gitkeep
dotfiles/.local/.gitkeep
```

- [ ] **Step 4: Verify the scaffold exists**

Run: `rg --files .`
Expected: output includes `dotfiles/.gitkeep`, `dotfiles/.config/.gitkeep`, and `dotfiles/.local/.gitkeep`

- [ ] **Step 5: Skip commit**

Do not create a commit because the user explicitly requested no commits.

### Task 2: Write the repository README

**Files:**
- Create: `README.md`

- [ ] **Step 1: Write the README content**

Create `README.md` with content equivalent to:

```markdown
# dotfiles-arch

Repositório simples para armazenar minhas configurações pessoais do Arch Linux.

## Estrutura

Os arquivos dentro de `dotfiles/` espelham a estrutura do `$HOME`.

Exemplos:

- `dotfiles/.config/nvim` -> `~/.config/nvim`
- `dotfiles/.zshrc` -> `~/.zshrc`
- `dotfiles/.local/bin/script` -> `~/.local/bin/script`

## Uso

Copie manualmente os arquivos ou diretórios desejados para os caminhos equivalentes no seu `$HOME`.

## Observações

- Este repositório contém apenas configurações
- Instalação de programas e pacotes deve ser feita manualmente
- Não versionar segredos, chaves, tokens, histórico de shell ou caches
```

- [ ] **Step 2: Verify the README is short and aligned with the spec**

Checklist:

```text
- explains the repository purpose
- states the install method is manual
- shows path mapping examples
- warns that packages must be installed manually
- warns against committing secrets and transient files
```

- [ ] **Step 3: Verify the file can be read cleanly**

Run: `sed -n '1,200p' README.md`
Expected: the README renders as a short, readable manual guide

- [ ] **Step 4: Skip commit**

Do not create a commit because the user explicitly requested no commits.

### Task 3: Validate the initial repository state

**Files:**
- Verify: `README.md`
- Verify: `dotfiles/.gitkeep`
- Verify: `dotfiles/.config/.gitkeep`
- Verify: `dotfiles/.local/.gitkeep`

- [ ] **Step 1: Verify top-level structure**

Run: `rg --files .`
Expected: output includes `README.md`, the spec, the plan, and the placeholder files under `dotfiles/`

- [ ] **Step 2: Confirm the repository matches the agreed non-goals**

Checklist:

```text
- no install.sh exists
- no packages.txt exists
- no bootstrap scripts exist
- no symlink automation exists
```

- [ ] **Step 3: Hand off for adding real configs**

After validation, the next manual step is to copy real config files from the current `$HOME` into `dotfiles/` while preserving their paths.

- [ ] **Step 4: Skip commit**

Do not create a commit because the user explicitly requested no commits.
