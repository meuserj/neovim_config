-- Fall back to the file's directory so Taplo doesn't report
-- "this document has been excluded" on standalone TOML files outside a git/taplo root
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      taplo = {
        root_dir = function(bufnr, on_dir)
          local fname = vim.api.nvim_buf_get_name(bufnr)
          local root = vim.fs.root(bufnr, { ".taplo.toml", "taplo.toml", ".git" })
          on_dir(root or (fname ~= "" and vim.fs.dirname(fname) or nil))
        end,
      },
    },
  },
}
