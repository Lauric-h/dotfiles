# Dotfiles

macOS setup shared between two Macs (pro + perso), managed by **chezmoi** and **Homebrew**.

---

## 🚀 Install

```bash
# 1. Homebrew: https://brew.sh
# 2. SSH key + GitHub: see docs/install.md
brew install chezmoi
chezmoi init --apply git@github.com:Lauric-h/dotfiles.git
```

`chezmoi apply` deploys the dotfiles, then runs:
- `brew bundle` on `~/.Brewfile` (re-runs whenever the Brewfile changes)
- macOS defaults: keyboard, trackpad, Finder, Dock, ⌘Space freed for Tinycast (re-runs whenever the script changes)

Then follow the manual steps in [docs/install.md](docs/install.md).

### Pro / perso

Only difference, by hostname (`dkt-saga` = pro):

| | Pro | Perso |
|---|---|---|
| Docker runtime | Colima (`~/.colima`) | OrbStack |

---

## 📦 Stack

- **Terminal**: Rex (multiplexer) + Orca (agent worktrees) + OMP (coding agent)
- **Shell**: fish + Starship + atuin + zoxide + fzf
- **Editor**: Neovim (`vim.pack`, Treesitter, LSP via Mason, blink.cmp)
- **Git**: gh, delta, lazygit, sem, worktrunk
- **Dev**: PHP 8.5 + Symfony CLI, Go, Node, uv, Docker
- **Apps**: Firefox, Chrome, Slack, Bruno, Sequel Ace, Heynote, Tinycast

Cheatsheet: [docs/terminal_cheatsheet.md](docs/terminal_cheatsheet.md).

---

## 🔄 Daily use

Edit a dotfile (source + apply):
```bash
chezmoi edit --apply ~/.config/fish/config.fish
```

A tool rewrote its own config (e.g. OMP `config.yml`):
```bash
chezmoi re-add
```

Add a tool (strict Brewfile: anything not listed gets removed by `cleanup`):
```bash
chezmoi edit --apply ~/.Brewfile    # brew bundle runs automatically
```

Remove tools not in the Brewfile:
```bash
brew bundle cleanup --global          # dry run (--global = ~/.Brewfile)
brew bundle cleanup --global --force
```

Sync from the other Mac:
```bash
chezmoi update
```

Update everything:
```bash
brew update && brew upgrade
nvim +'lua vim.pack.update()'      # review, then :write to apply
```

---

## 📁 Structure

```
.chezmoiscripts/   brew bundle + macOS defaults (run_onchange)
.chezmoiignore     README/docs not deployed; .colima pro only
dot_Brewfile.tmpl  Homebrew packages (pro/perso by hostname)
dot_config/        fish, nvim, starship, atuin, git, gh, lazygit, superfile
dot_omp/           OMP config, AGENTS.md, skills
dot_orca/          Orca keybindings
dot_colima/        Colima VM (pro)
dot_docker/        docker compose/buildx CLI plugins
dot_gitconfig, dot_ideavimrc, dot_zprofile
docs/              install steps + cheatsheet
```
