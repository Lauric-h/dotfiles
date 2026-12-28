local Snacks = require("snacks")

-- 1. Diagnostics natifs
vim.diagnostic.config({
  severity_sort = true,
  update_in_insert = false,
  underline = true,
  virtual_text = {
    spacing = 2,
    source = "if_many",
    prefix = "●",
  },
  float = {
    border = "rounded",
    source = "if_many",
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = " ",
    },
  },
})

-- Pickers de diagnostics globaux (fonctionnent aussi avec nvim-lint / PHPStan sans LSP)
vim.keymap.set("n", "<leader>xd", function()
  Snacks.picker.diagnostics_buffer()
end, { desc = "Diagnostics du buffer courant" })
vim.keymap.set("n", "<leader>xx", function()
  Snacks.picker.diagnostics()
end, { desc = "Diagnostics du workspace" })

-- 2. Autocomplétion & signature help (blink.cmp)
local blink = require("blink.cmp")
blink.setup({
  keymap = { preset = "default" }, -- <C-space> menu/docs, <C-y> valider, <C-n>/<C-p> naviguer, <C-k> signature
  appearance = {
    nerd_font_variant = "mono",
  },
  completion = {
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
    },
  },
  signature = {
    enabled = true,
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  fuzzy = {
    implementation = "prefer_rust_with_warning",
  },
})

-- 3. Partage des capabilities blink.cmp à tous les serveurs LSP avant leur activation
vim.lsp.config("*", {
  capabilities = blink.get_lsp_capabilities(),
})

-- 4. Mason + mason-lspconfig (gopls et lua_ls ici ; phpactor arrive à l'étape 6)
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {
    "phpactor",
    "twiggy_language_server",
    "gopls",
    "lua_ls",
  },
  automatic_enable = true, -- Appelle vim.lsp.enable() automatiquement via les specs de nvim-lspconfig
})

-- 5. Raccourcis LSP attachés uniquement aux buffers avec un serveur actif
-- (grn, gra, K, ]d, [d et <C-w>d restent les défauts natifs Neovim)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function(ev)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = ev.buf, desc = desc })
    end

    map("gd", function() Snacks.picker.lsp_definitions() end, "LSP: Go to definition")
    map("gD", function() Snacks.picker.lsp_declarations() end, "LSP: Go to declaration")
    map("grr", function() Snacks.picker.lsp_references() end, "LSP: Find references")
    map("gri", function() Snacks.picker.lsp_implementations() end, "LSP: Go to implementation")
    map("grt", function() Snacks.picker.lsp_type_definitions() end, "LSP: Type definition")
    map("gO", function() Snacks.picker.lsp_symbols() end, "LSP: Symboles du fichier")
    map("<leader>ss", function() Snacks.picker.lsp_symbols() end, "LSP: Symboles du fichier")
    map("<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, "LSP: Symboles du workspace")
  end,
})
