-- Les hooks PackChanged doivent impérativement être déclarés AVANT vim.pack.add()
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= "install" and kind ~= "update" then
      return
    end

    if name == "nvim-treesitter" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

-- Registre centralisé des plugins gérés nativement par vim.pack
vim.pack.add({
  -- Thème
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },

  -- UI, navigation & ergonomie
  "https://github.com/echasnovski/mini.nvim",
  "https://github.com/folke/snacks.nvim",
  "https://github.com/folke/flash.nvim",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
  "https://github.com/folke/todo-comments.nvim",
  "https://github.com/abecodes/tabout.nvim",
  "https://github.com/rachartier/tiny-cmdline.nvim",

  -- Treesitter
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },

  -- LSP, Mason & autocomplétion
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/mason-org/mason-lspconfig.nvim",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },

  -- Formattage et lint
  "https://github.com/stevearc/conform.nvim",

  -- Git & code review
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/CoreyKaylor/diffbandit.nvim",
  "https://github.com/NeogitOrg/neogit",
})

-- Ordre de chargement maîtrisé
require("config.colorscheme")
require("plugins.ui")
require("plugins.snacks")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.quality")
require("plugins.git")
