local ts = require("nvim-treesitter")

-- Parseurs pour votre stack (PHP/Symfony/Twig, Go, infra, docs, config Neovim)
local parsers = {
  "php",
  "phpdoc",
  "twig",
  "go",
  "gomod",
  "gosum",
  "gowork",
  "sql",
  "yaml",
  "json",
  "toml",
  "markdown",
  "markdown_inline",
  "bash",
  "dockerfile",
  "lua",
  "luadoc",
  "vim",
  "vimdoc",
  "query",
  "diff",
  "gitcommit",
  "gitignore",
  "html",
  "css",
  "javascript",
}

-- Installation asynchrone des parseurs manquants (no-op si déjà présents)
ts.install(parsers)

-- Utilise le parseur json pour jsonc
vim.treesitter.language.register("json", "jsonc")

-- Active highlighting, indentation et folding natif via FileType
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true }),
  callback = function(ev)
    -- Évite de toucher aux buffers UI (mason, snacks picker, etc.)
    if vim.bo[ev.buf].buftype ~= "" then
      return
    end

    local ok = pcall(vim.treesitter.start, ev.buf)
    if not ok then
      return
    end

    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

    for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
      vim.wo[win].foldmethod = "expr"
      vim.wo[win].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[win].foldlevel = 99 -- Tout ouvert par défaut ; plier/déplier avec za / zM / zR
    end
  end,
})

-- Text-objects et navigation structurelle (branche main)
local ts_textobjects = require("nvim-treesitter-textobjects")
local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")

ts_textobjects.setup({
  select = {
    lookahead = true, -- Saute automatiquement vers le prochain objet si le curseur est avant
  },
  move = {
    set_jumps = true, -- Ajoute les sauts à la jumplist (retour avec <C-o>)
  },
})

local map = vim.keymap.set

-- Sélection AST (note : à l'étape 8, on vérifiera la cohabitation af/if avec mini.ai)
local select_maps = {
  ["af"] = { "@function.outer", "Fonction / méthode (ext.)" },
  ["if"] = { "@function.inner", "Fonction / méthode (int.)" },
  ["ac"] = { "@class.outer", "Classe (ext.)" },
  ["ic"] = { "@class.inner", "Classe (int.)" },
  ["aa"] = { "@parameter.outer", "Argument / paramètre (ext.)" },
  ["ia"] = { "@parameter.inner", "Argument / paramètre (int.)" },
}
for key, cfg in pairs(select_maps) do
  map({ "x", "o" }, key, function()
    select.select_textobject(cfg[1], "textobjects")
  end, { desc = "TS: " .. cfg[2] })
end

-- Navigation par méthode / classe (]c/[c volontairement évités pour Gitsigns & DiffBandit)
local move_next_start = {
  ["]m"] = { "@function.outer", "Début de méthode/fonction suivante" },
  ["]]"] = { "@class.outer", "Début de classe suivante" },
}
local move_next_end = {
  ["]M"] = { "@function.outer", "Fin de méthode/fonction suivante" },
  ["]["] = { "@class.outer", "Fin de classe suivante" },
}
local move_prev_start = {
  ["[m"] = { "@function.outer", "Début de méthode/fonction précédente" },
  ["[["] = { "@class.outer", "Début de classe précédente" },
}
local move_prev_end = {
  ["[M"] = { "@function.outer", "Fin de méthode/fonction précédente" },
  ["[]"] = { "@class.outer", "Fin de classe précédente" },
}

for key, cfg in pairs(move_next_start) do
  map({ "n", "x", "o" }, key, function() move.goto_next_start(cfg[1], "textobjects") end, { desc = "TS: " .. cfg[2] })
end
for key, cfg in pairs(move_next_end) do
  map({ "n", "x", "o" }, key, function() move.goto_next_end(cfg[1], "textobjects") end, { desc = "TS: " .. cfg[2] })
end
for key, cfg in pairs(move_prev_start) do
  map({ "n", "x", "o" }, key, function() move.goto_previous_start(cfg[1], "textobjects") end, { desc = "TS: " .. cfg[2] })
end
for key, cfg in pairs(move_prev_end) do
  map({ "n", "x", "o" }, key, function() move.goto_previous_end(cfg[1], "textobjects") end, { desc = "TS: " .. cfg[2] })
end
