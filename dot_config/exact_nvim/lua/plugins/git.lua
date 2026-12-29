local Snacks = require("snacks")
local map = vim.keymap.set

-- 1. Couche buffer : modifications inline et actions par hunk (gitsigns.nvim)
require("gitsigns").setup({
  current_line_blame = false, -- Minimaliste par défaut ; blâme complet à la demande via <leader>hb
  on_attach = function(bufnr)
    local gs = require("gitsigns")
    local bmap = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    -- Navigation entre hunks (respecte ]c/[c natif dans les vues diff)
    bmap("n", "]h", function()
      if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
      else
        gs.nav_hunk("next")
      end
    end, "Git: Hunk suivant")

    bmap("n", "[h", function()
      if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
      else
        gs.nav_hunk("prev")
      end
    end, "Git: Hunk précédent")

    -- Actions sur hunks et buffer
    bmap("n", "<leader>hs", gs.stage_hunk, "Git: Stage / unstage hunk")
    bmap("v", "<leader>hs", function()
      gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Git: Stage / unstage sélection")

    bmap("n", "<leader>hr", gs.reset_hunk, "Git: Reset hunk")
    bmap("v", "<leader>hr", function()
      gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Git: Reset sélection")

    bmap("n", "<leader>hS", gs.stage_buffer, "Git: Stage buffer")
    bmap("n", "<leader>hR", gs.reset_buffer, "Git: Reset buffer")
    bmap("n", "<leader>hp", gs.preview_hunk, "Git: Prévisualiser le hunk")
    bmap("n", "<leader>hb", function()
      gs.blame_line({ full = true })
    end, "Git: Blâme détaillé de la ligne")
  end,
})

-- 2. Couche diff visuel & conflits 3-voies (diffbandit.nvim)
require("diffbandit").setup({})

map("n", "<leader>dd", "<cmd>DiffBandit<cr>", { desc = "DiffBandit: Ouvrir la vue diff" })
-- À activer après vérification de la syntaxe exacte via `:DiffBandit <Tab>` ou `:help diffbandit` :
-- map("n", "<leader>dm", "<cmd>DiffBandit ...<cr>", { desc = "DiffBandit: Comparer avec main" })
-- map("n", "<leader>dc", "<cmd>DiffBandit ...<cr>", { desc = "DiffBandit: Résoudre les conflits" })
-- map("n", "<leader>dh", "<cmd>DiffBandit ...<cr>", { desc = "DiffBandit: Historique / log visuel" })

-- 3. Couche opérations Git & rebase interactif (neogit)
local neogit = require("neogit")
neogit.setup({
  graph_style = "unicode",
  diff_viewer = "diffbandit",
  integrations = {
    snacks = true,
  },
})

map("n", "<leader>gg", function()
  neogit.open()
end, { desc = "Neogit: Status / commits / rebase" })

-- 4. Pickers Git rapides (snacks.nvim)
map("n", "<leader>gs", function()
  Snacks.picker.git_status()
end, { desc = "Git: Fichiers modifiés (picker)" })
map("n", "<leader>gl", function()
  Snacks.picker.git_log()
end, { desc = "Git: Historique des commits" })
map("n", "<leader>gL", function()
  Snacks.picker.git_log_file()
end, { desc = "Git: Historique du fichier courant" })
map("n", "<leader>gb", function()
  Snacks.picker.git_branches()
end, { desc = "Git: Branches" })
