# Dotfiles

Personal macOS setup using **chezmoi** and **Homebrew**.

---

## 🚀 Install

```bash
brew install chezmoi
chezmoi init https://github.com/<your-username>/dotfiles.git
chezmoi apply
```

### Specific installs
Apps outside Homebrew (download from their sites): **Rex**, **Orca**.

Agent skills (`~/.agents/skills`, managed by `npx skills`):
```bash
npx skills add -g archify.si
npx skills add -g juliusbrussee/caveman
npx skills add -g wondelai/skills        # clean-architecture, domain-driven-design, software-design-philosophy
npx skills add -g vercel-labs/skills     # find-skills
npx skills add -g DietrichGebert/ponytail
rex skill setup                          # rex
# orca-cli, orca-computer-use, orchestration: installed by Orca
```

Install ponytail/caveman skills for omp
```bash
omp install omp-ponytail-caveman
# then in omp
/ponytail install-skills
/caveman install-skills
```

---

## 📦 Includes

- fish + Starship + atuin
- Neovim (vim.pack + Treesitter)
- Homebrew packages (PHP, Node, Go, Docker, etc.)

---

## 🔄 Update

Add a tool:

```bash
brew install <tool>
chezmoi edit ~/.Brewfile
```

Update Neovim plugins:

```bash
nvim
:lua vim.pack.update()
```

Retrieve chezmoi changes:
```bash
chezmoi update
```

Update brew apps:
```bash
brew bundle --file=~/.Brewfile
```


---

## 📁 Structure

```
dot_config/
dot_zshrc
dot_Brewfile
.chezmoiscripts/
docs/
```
