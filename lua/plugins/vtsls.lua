-- TS 5.9.3 crashes ("Unexpected node") computing function return type inlay hints
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      vtsls = {
        settings = {
          typescript = { inlayHints = { functionLikeReturnTypes = { enabled = false } } },
          javascript = { inlayHints = { functionLikeReturnTypes = { enabled = false } } },
        },
      },
    },
  },
}
