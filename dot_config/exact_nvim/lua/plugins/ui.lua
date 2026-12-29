-- 1. Icônes modernes (chargées en premier pour snacks, which-key, render-markdown)
local mini_icons = require("mini.icons")
mini_icons.setup()
mini_icons.mock_nvim_web_devicons()

-- 2. Text-objects avancés (a et f laissés à nvim-treesitter-textobjects)
require("mini.ai").setup({
  n_lines = 500,
  custom_textobjects = {
    a = false,
    f = false,
  },
})

-- 3. Manipulation des guillemets / parenthèses / balises (préfixe gs pour ne pas bloquer flash sur s)
require("mini.surround").setup({
  mappings = {
    add = "gsa", -- gsa + motion/text-object + caractère (ex: gsaiw")
    delete = "gsd", -- ex: gsd'
    find = "gsf",
    find_left = "gsF",
    highlight = "gsh",
    replace = "gsr", -- ex: gsr'"
    update_n_lines = "gsn",
  },
})

-- 4. Statusline minimaliste (détecte automatiquement gitsigns et vim.diagnostic).
-- Contenu par défaut + "recording @q" et touches en attente (%S), masqués par cmdheight=0.
local statusline = require("mini.statusline")
statusline.setup({
  use_icons = true,
  content = {
    active = function()
      local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
      local reg = vim.fn.reg_recording()
      return statusline.combine_groups({
        { hl = mode_hl, strings = { mode, reg ~= "" and ("recording @" .. reg) or "" } },
        {
          hl = "MiniStatuslineDevinfo",
          strings = {
            statusline.section_git({ trunc_width = 40 }),
            statusline.section_diff({ trunc_width = 75 }),
            statusline.section_diagnostics({ trunc_width = 75 }),
            statusline.section_lsp({ trunc_width = 75 }),
          },
        },
        "%<",
        { hl = "MiniStatuslineFilename", strings = { statusline.section_filename({ trunc_width = 140 }) } },
        "%=",
        { hl = "MiniStatuslineFileinfo", strings = { "%S", statusline.section_fileinfo({ trunc_width = 120 }) } },
        {
          hl = mode_hl,
          strings = {
            statusline.section_searchcount({ trunc_width = 75 }),
            statusline.section_location({ trunc_width = 75 }),
          },
        },
      })
    end,
  },
})
vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
  group = vim.api.nvim_create_augroup("StatuslineRecording", { clear = true }),
  callback = function()
    vim.schedule(function() vim.cmd.redrawstatus() end) -- reg_recording() n'est à jour qu'après l'événement
  end,
})

-- 5. Sauts rapides à l'écran (/, n, N, *, # restent 100 % natifs Vim)
local flash = require("flash")
flash.setup({
  modes = {
    search = {
      enabled = false,
    },
  },
})

vim.keymap.set({ "n", "x", "o" }, "s", function()
  flash.jump()
end, { desc = "Flash: Saut rapide" })

vim.keymap.set({ "n", "x", "o" }, "S", function()
  flash.treesitter()
end, { desc = "Flash: Sélection nœud Treesitter" })

vim.keymap.set("o", "r", function()
  flash.remote()
end, { desc = "Flash: Action distante" })

vim.keymap.set({ "o", "x" }, "R", function()
  flash.treesitter_search()
end, { desc = "Flash: Recherche Treesitter" })

vim.keymap.set("c", "<C-s>", function()
  flash.toggle()
end, { desc = "Flash: Activer/désactiver pendant /" })

-- 6. Aide contextuelle aux raccourcis
require("which-key").setup({
  preset = "modern",
  spec = {
    { "<leader>b", group = "Buffers" },
    { "<leader>c", group = "Code / Format" },
    { "<leader>d", group = "Diff" },
    { "<leader>f", group = "Rechercher" },
    { "<leader>g", group = "Git" },
    { "<leader>h", group = "Hunks Git" },
    { "<leader>s", group = "Symboles LSP" },
    { "<leader>x", group = "Diagnostics" },
    { "gr", group = "LSP" },
    { "gs", group = "Surround", mode = { "n", "x" } },
    { "[", group = "Précédent" },
    { "]", group = "Suivant" },
  },
})

-- 7. Rendu Markdown inline (pratique pour relire les plans OMP)
require("render-markdown").setup({})

-- 8. Paires automatiques () [] {} "" ''
require("mini.pairs").setup()

-- 9. Sortir d'une paire avec <Tab> / <S-Tab>.
-- blink.cmp (preset default) garde <Tab> pour sauter dans les snippets et appelle ce mapping en fallback.
require("tabout").setup({
  tabkey = "<Tab>",
  backwards_tabkey = "<S-Tab>",
  act_as_tab = true,
  completion = false, -- blink.cmp n'utilise pas <Tab> pour naviguer dans le menu
})

-- 10. Déplacer lignes / sélection.
-- Visuel : H/J/K/L (Alt+hjkl produit des caractères spéciaux sous macOS AZERTY). Normal : Alt+hjkl par défaut.
require("mini.move").setup({
  mappings = {
    left = "H",
    right = "L",
    down = "J",
    up = "K",
  },
})

-- 11. TODO / FIXME / HACK / NOTE surlignés et navigables
require("todo-comments").setup()
vim.keymap.set("n", "]t", function() require("todo-comments").jump_next() end, { desc = "TODO suivant" })
vim.keymap.set("n", "[t", function() require("todo-comments").jump_prev() end, { desc = "TODO précédent" })
vim.keymap.set("n", "<leader>ft", function() require("snacks").picker.todo_comments() end, { desc = "Rechercher les TODO" })

-- 12. Cmdline centrée (ui2 activé dans config.options) ; le menu blink.cmp suit la fenêtre
local tiny_cmdline = require("tiny-cmdline")
tiny_cmdline.setup({
  on_reposition = tiny_cmdline.adapters.blink,
})
