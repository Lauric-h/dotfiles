local Snacks = require("snacks")

Snacks.setup({
  -- Remplace vim.ui.input par une fenêtre flottante propre (utile pour créer/renommer dans l'explorateur)
  input = { enabled = true },

  -- Sidebar arborescente à gauche (remplace netrw dès l'ouverture d'un dossier, ex: `nvim .`)
  explorer = {
    enabled = true,
    replace_netrw = true,
  },

  -- Indent
  indent = {
    enabled = true,
    animate = { enabled = false },
  },

  -- Moteur unique de recherche (fichiers, grep, buffers, puis LSP et Git aux étapes suivantes)
  picker = {
    enabled = true,
    ui_select = true, -- Remplace vim.ui.select (menus de code actions, etc.)
    sources = {
      files = {
        hidden = true, -- Inclut .env, .github/, etc. (le .gitignore reste respecté par fd)
        exclude = { ".git" },
      },
      grep = {
        hidden = true,
        exclude = { ".git" },
      },
      explorer = {
        hidden = true,
        auto_close = false, -- Arborescence persistante
        watch = true, -- Suit les fichiers créés/supprimés par OMP
        layout = {
          preset = "sidebar",
          preview = false,
          layout = {
            width = 34,
          },
        },
      },
    },
  },
})

local map = vim.keymap.set

-- Recherche et navigation (étape 3)
map("n", "<leader><space>", function() Snacks.picker.smart() end, { desc = "Smart Find Files (récents + projet)" })
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Rechercher un fichier" })
map("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "Recherche globale (grep)" })
map({ "n", "x" }, "<leader>fw", function() Snacks.picker.grep_word() end, { desc = "Grep du mot ou de la sélection" })
map("n", "<leader>fl", function() Snacks.picker.lines() end, { desc = "Rechercher dans le fichier courant" })
map("n", "<leader>fr", function() Snacks.picker.resume() end, { desc = "Reprendre la dernière recherche" })

-- Explorateur et buffers (étape 4)
map("n", "<leader>e", function() Snacks.explorer() end, { desc = "Afficher / masquer l'explorateur" })
map("n", "<leader>bb", function() Snacks.picker.buffers() end, { desc = "Buffers ouverts (flottant)" })
map("n", "<leader>,", function() Snacks.picker.buffers() end, { desc = "Buffers ouverts (flottant)" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Fermer le buffer sans casser les splits" })
