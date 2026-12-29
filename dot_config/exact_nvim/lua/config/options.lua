local opt = vim.opt

-- Synchronisation avec les agents externes (OMP / worktrees)
opt.autoread = true
opt.updatetime = 250 -- Déclenche CursorHold rapidement pour checktime et diagnostics

-- Numérotation & lisibilité
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes" -- Évite le décalage horizontal avec Gitsigns / diagnostics
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.termguicolors = true

-- Indentation par défaut (PSR-12 / PHP ; .editorconfig reste actif nativement)
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true

-- Espaces visibles (remplace mini.trailspace nativement)
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Recherche native Vim (/, n, N, *, #)
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split" -- Aperçu en direct des substitutions :%s

-- Splits & confort d'édition
opt.splitright = true
opt.splitbelow = true
opt.clipboard = "unnamedplus"
opt.undofile = true -- Historique d'annulation persistant entre sessions
opt.confirm = true -- Demande avant de quitter un buffer modifié
opt.timeoutlen = 300 -- Réactivité pour which-key

-- Cmdline flottante native (ui2) centrée par tiny-cmdline.nvim : doit précéder vim.pack.add
opt.cmdheight = 0
opt.showcmdloc = "statusline" -- Touches en attente (d2, "a…) dans la statusline, invisible sinon avec cmdheight=0
require("vim._core.ui2").enable({})

-- Diff natif amélioré
opt.diffopt:append({ "linematch:60", "algorithm:histogram" })
