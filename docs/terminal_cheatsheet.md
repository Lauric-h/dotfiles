# Cheatsheet

## Terminal

### Rex (multiplexer)

| Command | Action |
|---|---|
| `rex new` | New session |
| `rex ls` | List sessions |
| `rex split` | Split the focused block |
| `rex zoom` / `rex focus` / `rex swap` / `rex resize` | Layout |
| `rex capture` | Print a block's screen + scrollback |
| `rex fwd` | Forward a port / socket |

### Orca (custom keybindings, `Mod` = ⌘)

| Keys | Action |
|---|---|
| `⌘ ,` | Settings |
| `⌘ H` | Toggle left sidebar |
| `⌘ ]` / `Ctrl L` | Next pane |
| `⌘ [` / `Ctrl H` | Previous pane |
| `⌘ ⇧ C` | Quick commands menu |
| `⌘ ⌃ R` | Rename tab |

### fish

| Keys / command | Action |
|---|---|
| `→` or `Ctrl F` | Accept autosuggestion |
| `Ctrl R` / `↑` | atuin history search (`Enter` runs, `Tab` edits first) |
| `Ctrl T` | fzf: insert file path |
| `Alt C` | fzf: cd into subdirectory (Alt needs Option-as-Meta) |
| `cd foo` | zoxide jump to best match for `foo` |
| `cdi` | zoxide interactive pick (fzf) |
| `abbr` | List abbreviations (expand on space) |

Abbreviations:

| Abbr | Expands to |
|---|---|
| `gs` | `git status` |
| `gpl` / `gp` | `git pull` / `git push` |
| `gc` / `gcb` | `git checkout` / `git checkout -b` |
| `g-am` | `git commit -am` |
| `gcmpl` | `git checkout main && git pull` |
| `shb` | current branch name |
| `sf` / `sfc` | `symfony` / `symfony console` |
| `sfserve` / `sfstop` / `sflog` | Symfony local server start / stop / logs |
| `sfproxy` | `symfony local:proxy:start` |

Aliases: `ls` = eza (icons, all, one per line), `lst` = tree, `cat` = bat.

### CLI tools

| Command | Action |
|---|---|
| `wt switch -c <branch>` | worktrunk: create + switch to a worktree |
| `wt list` / `wt remove` / `wt merge` | List / remove / merge worktrees |
| `lazygit` | Git TUI |
| `gh pr checkout <n>` | Checkout a PR (alias `gh co`) |
| `spf` | superfile file manager |
| `vy <file>` | Explore JSON / YAML |
| `btop` | Resource monitor |
| `rg` / `fd` | Search content / files |

---

## Neovim

Leader = `Space`. Press `Space` and wait: which-key lists everything.

AZERTY: `ç` = `[` and `à` = `]` in normal/visual mode (`àh` = next hunk, `çd` = previous diagnostic…).

### Basics

| Keys | Action |
|---|---|
| `Space w` | Save |
| `Esc` | Clear search highlight |
| `Ctrl d` / `Ctrl u` | Half page down / up (centered) |
| `Ctrl h/j/k/l` | Move between splits |
| `Ctrl ←↑↓→` | Resize split |
| `]q` / `[q` | Next / previous quickfix item |
| `za` / `zM` / `zR` | Toggle fold / close all / open all (Treesitter folds) |
| `:%s/a/b` | Substitute, with live preview split |
| `q{reg}` … `q`, `@{reg}` | Record / replay macro (`recording @q` shows in statusline) |

### Find (snacks picker)

| Keys | Action |
|---|---|
| `Space Space` | Smart find (recent + project files) |
| `Space ff` | Files |
| `Space fg` | Grep in project |
| `Space fw` | Grep word under cursor / selection |
| `Space fl` | Lines in current file |
| `Space ft` | TODO / FIXME / HACK comments |
| `Space fr` | Resume last picker |
| `Space ,` or `Space bb` | Open buffers |
| `Space bd` | Close buffer, keep splits |

In a picker: `Ctrl j/k` or `Ctrl n/p` to move, `Ctrl v` / `Ctrl s` to open in vertical / horizontal split, `Esc` to close.

### Explorer (`Space e`)

| Keys | Action |
|---|---|
| `l` / `h` | Open / close directory |
| `Backspace` | Go to parent |
| `a` | Add file (end with `/` for a directory) |
| `r` / `d` | Rename / delete |
| `c` / `m` | Copy / move |
| `y` / `p` | Yank / paste |
| `H` / `I` | Toggle hidden / ignored files |
| `o` | Open with macOS app |
| `Z` | Collapse all |
| `]g` / `[g` | Next / previous git change |

### Editing

| Keys | Action |
|---|---|
| `gcc` / `gc{motion}` | Toggle comment line / motion |
| `gsa{motion}{char}` | Surround add: `gsaiw"` quotes a word |
| `gsd{char}` | Surround delete: `gsd'` |
| `gsr{old}{new}` | Surround replace: `gsr'"` |
| `Tab` / `Shift Tab` (insert) | Jump out of / back into `()` `[]` `""`… (snippet jump when a snippet is active) |
| `H/J/K/L` (visual) | Move selection left / down / up / right |
| `Alt h/j/k/l` (normal) | Move line (needs Option-as-Meta) |
| `<` / `>` (visual) | Indent, keep selection |
| `]t` / `[t` | Next / previous TODO comment |

Pairs `()` `[]` `{}` `""` `''` close automatically.

### Text objects (`v`, `d`, `c`, `y` + object)

| Object | Selects |
|---|---|
| `af` / `if` | Function / method (outer / inner) |
| `ac` / `ic` | Class |
| `aa` / `ia` | Argument / parameter |
| `ab` / `ib` | Any bracket `()` `[]` `{}` |
| `aq` / `iq` | Any quote |
| `at` / `it` | HTML / Twig tag |
| `in(` / `il(` | Next / last `(` block, from anywhere on the line |

Examples: `cif` rewrites a method body, `daa` deletes an argument, `ciq` changes a string.

### Treesitter navigation

| Keys | Action |
|---|---|
| `]m` / `[m` | Next / previous method start |
| `]M` / `[M` | Next / previous method end |
| `]]` / `[[` | Next / previous class start |

### Flash (jumps)

| Keys | Action |
|---|---|
| `s{chars}{label}` | Jump anywhere on screen |
| `S{label}` | Select a Treesitter node |
| `yr{chars}{label}{motion}` | Remote: operate elsewhere, cursor comes back (`yr` + label + `iw` yanks a distant word; works with `d`, `c`) |
| `dR{search}{label}` | Operate on a Treesitter node found by search |
| `/` then `Ctrl s` | Toggle flash labels during search |

### LSP

| Keys | Action |
|---|---|
| `gd` / `gD` | Definition / declaration |
| `grr` | References |
| `gri` | Implementations |
| `grt` | Type definition |
| `grn` | Rename |
| `gra` | Code actions (PHP: import class, generate…) |
| `K` | Hover documentation |
| `gO` or `Space ss` | Symbols in file |
| `Space sS` | Symbols in workspace |
| `]d` / `[d` | Next / previous diagnostic |
| `Ctrl w d` | Diagnostic under cursor (float) |
| `Space xd` / `Space xx` | Diagnostics: buffer / workspace |
| `Space cf` | Format file / selection (conform) |

### Completion (blink.cmp)

| Keys | Action |
|---|---|
| `Ctrl Space` | Open menu / toggle docs |
| `Ctrl n` / `Ctrl p` or `↓` / `↑` | Next / previous item |
| `Ctrl y` | Accept |
| `Ctrl e` | Cancel |
| `Ctrl b` / `Ctrl f` | Scroll docs |
| `Ctrl k` | Toggle signature help |

### Git

| Keys | Action |
|---|---|
| `]h` / `[h` | Next / previous hunk |
| `Space hp` | Preview hunk |
| `Space hs` / `Space hr` | Stage / reset hunk (or visual selection) |
| `Space hS` / `Space hR` | Stage / reset buffer |
| `Space hb` | Blame line (full) |
| `Space gg` | Neogit (status, commit, rebase…) |
| `Space gs` | Changed files (picker) |
| `Space gl` / `Space gL` | Log: project / current file |
| `Space gb` | Branches |
| `Space dd` | DiffBandit diff view |

### Maintenance

| Command | Action |
|---|---|
| `:lua vim.pack.update()` | Update plugins (review, then `:write`) |
| `:lua vim.pack.del({'name'})` | Remove a plugin (after removing it from `plugins/init.lua`) |
| `:Mason` | LSP servers / tools |
| `:checkhealth` | Diagnose setup |
