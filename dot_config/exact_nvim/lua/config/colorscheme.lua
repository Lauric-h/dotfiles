require("catppuccin").setup({
  flavour = "mocha", -- "latte", "frappe", "macchiato", "mocha"
  transparent_background = true,
  styles = {
    comments = { "italic" },
    keywords = {},
  },
})

vim.cmd.colorscheme("catppuccin")

for _, group in ipairs({
  "NormalFloat",
  "FloatBorder",
  "FloatTitle",
  "SnacksNormal",
  "SnacksNormalNC",
}) do
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
  hl.bg = nil
  hl.ctermbg = nil
  vim.api.nvim_set_hl(0, group, hl)
end
