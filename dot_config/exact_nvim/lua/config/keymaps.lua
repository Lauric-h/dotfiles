local map = vim.keymap.set

-- Effacer la surbrillance de recherche avec Échap
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Effacer la surbrillance de recherche" })

-- Navigation entre fenêtres Neovim (100 % natif, sans tmux-navigator)
map("n", "<C-h>", "<C-w>h", { desc = "Fenêtre gauche" })
map("n", "<C-j>", "<C-w>j", { desc = "Fenêtre bas" })
map("n", "<C-k>", "<C-w>k", { desc = "Fenêtre haut" })
map("n", "<C-l>", "<C-w>l", { desc = "Fenêtre droite" })

-- Redimensionnement rapide des splits (utile en mode Diff / Review)
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Agrandir hauteur" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Réduire hauteur" })
map("n", "<C-Left>", "<cmd>vertical resize -4<cr>", { desc = "Réduire largeur" })
map("n", "<C-Right>", "<cmd>vertical resize +4<cr>", { desc = "Agrandir largeur" })

-- Remapping AZERTY : accès direct aux préfixes [ et ] (]h, ]d, ]m, ]c, ]q, [[, ]], etc.)
-- Mode insertion intact pour taper ç et à normalement ; f/t/r ciblent toujours les caractères littéraux.
-- Shift volontairement non mappé (Shift+ç = 9 et Shift+à = 0 sur macOS AZERTY).
map({ "n", "x", "o" }, "ç", "[", { remap = true, desc = "Préfixe [ (AZERTY)" })
map({ "n", "x", "o" }, "à", "]", { remap = true, desc = "Préfixe ] (AZERTY)" })

-- Garde le curseur centré lors du défilement et de la recherche
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Conserve la sélection visuelle après indentation
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Navigation quickfix
map("n", "]q", "<cmd>cnext<cr>zz", { desc = "Quickfix suivant" })
map("n", "[q", "<cmd>cprev<cr>zz", { desc = "Quickfix précédent" })

-- Sauvegarde rapide
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Enregistrer le fichier" })
