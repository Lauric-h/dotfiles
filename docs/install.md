# Install

Fresh Mac, in order. Everything not listed here is automated by `chezmoi apply`.

## 1. macOS

- Apple ID + iCloud, system updates
- Keyboard › Keyboard Shortcuts › Modifier Keys: swap **Control** and **Fn** (set per keyboard); leave **Caps Lock** on *Caps Lock*, any remap blocks Tinycast's Hyper key

## 2. Homebrew, SSH key, GitHub

Default shell is still zsh at this point.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install chezmoi gh

ssh-keygen -t ed25519 -C "h.lauric@outlook.com"
printf 'Host *\n  AddKeysToAgent yes\n  UseKeychain yes\n  IdentityFile ~/.ssh/id_ed25519\n' >> ~/.ssh/config
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
gh auth login -p ssh    # uploads ~/.ssh/id_ed25519.pub to GitHub
```

## 3. Dotfiles

```bash
chezmoi init --apply git@github.com:Lauric-h/dotfiles.git
```

Runs `brew bundle` (casks ask for the admin password) and the macOS defaults script.
Some Dock/Finder settings need a logout to fully apply.

## 4. Shell: fish

```bash
echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/fish
```

Restart the terminal. Optional: `atuin login` to sync shell history.

## 5. Apps outside Homebrew

- **Rex**: download from its site, then `rex skill setup`
- **Orca**: download from its site (installs its own agent skills and OMP extensions)
- **Docker runtime**: pro = Colima (started as a brew service), perso = open **OrbStack** once

## 6. Agents

```bash
omp            # then /login
omp install omp-ponytail-caveman
# in omp: /ponytail install-skills, /caveman install-skills

npx skills add -g archify.si
npx skills add -g juliusbrussee/caveman
npx skills add -g wondelai/skills        # clean-architecture, domain-driven-design, software-design-philosophy
npx skills add -g vercel-labs/skills     # find-skills
npx skills add -g DietrichGebert/ponytail
```

Use `-a` with your actual agents on `npx skills add` to avoid creating folders for uninstalled ones.

## 7. Neovim

First `nvim` launch installs plugins (`vim.pack`), Treesitter parsers and LSP servers (Mason: phpactor, twiggy, gopls, lua_ls). Wait for it, restart, then `:checkhealth`.

## 8. Manual settings

- **Tinycast**
  - Settings › Backup › Settings File: turn on **Sync settings file**, then choose **Import**. It loads `~/.config/tinycast/settings.json` (symlink into the chezmoi repo): ⌘Space hotkey, Hyper key on Caps Lock with Shift, app shortcuts (`✦R` Rex, `✦O` Orca, `✦F` Firefox, `✦C` Chrome, `✦S` Slack, `✦E` Finder, `✦N` Notes), window management
  - Later changes made in Tinycast land directly in the repo: commit them from `chezmoi cd`
  - Settings › Commands: enable Custom Commands, then **Import Raycast Scripts** from `~/.config/tinycast/scripts` (Caffeinate toggle, Caffeinate Status, Kill Application); turn on **Show confirmation** on each to see their message
  - Settings › Quicklinks: enable, then **Import Quicklinks** from `~/.config/tinycast/quicklinks.json` (Google Search, also offered as fallback for any typed text)
- **Dock**: remove unused apps
- **Finder**: pin project directories in the sidebar
- **Keyboard › Keyboard Shortcuts › App Shortcuts**: remap ⌘Q
- **Slack, Chrome, Firefox**: sign in
