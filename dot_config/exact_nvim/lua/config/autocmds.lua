local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Recharge automatiquement les fichiers modifiés sur disque par OMP / git
local agent_sync = augroup("AgentFileSync", { clear = true })
autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = agent_sync,
  callback = function()
    if vim.fn.mode() ~= "c" and vim.bo.buftype == "" then
      vim.cmd("checktime")
    end
  end,
})

autocmd("FileChangedShellPost", {
  group = agent_sync,
  callback = function()
    vim.notify("Fichier rechargé depuis le disque", vim.log.levels.INFO)
  end,
})

-- Flash discret à la copie (yank)
autocmd("TextYankPost", {
  group = augroup("HighlightYank", { clear = true }),
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})

-- Indentation 2 espaces pour Lua, YAML, JSON, Markdown
autocmd("FileType", {
  group = augroup("TwoSpaceIndent", { clear = true }),
  pattern = { "lua", "yaml", "json", "jsonc", "markdown" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})

-- Fermer les fenêtres utilitaires (help, quickfix, checkhealth...) avec q
autocmd("FileType", {
  group = augroup("QuickClose", { clear = true }),
  pattern = { "help", "qf", "checkhealth", "man", "lspinfo" },
  callback = function(ev)
    vim.bo[ev.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
  end,
})

-- Rééquilibre les splits si le terminal est redimensionné
autocmd("VimResized", {
  group = augroup("ResizeSplits", { clear = true }),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})
