return {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        unusedwrite = true,
        nilness = true,
        shadow = true,
        useany = true,
      },
      staticcheck = true,
      completeUnimported = true,
      usePlaceholders = true,
      gofumpt = false, -- Reste aligné sur gofmt standard dans conform.nvim
    },
  },
}
