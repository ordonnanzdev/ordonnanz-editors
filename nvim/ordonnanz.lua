-- ordonnanz for Neovim: one LSP client, no plugin.
-- Save as ~/.config/nvim/after/plugin/ordonnanz.lua or require it from your init.

vim.filetype.add({ extension = { ordn = "jsonc" } })

vim.lsp.config("ordonnanz", {
  cmd = { "ordonnanz", "lsp" },
  filetypes = { "jsonc" },
  root_markers = { ".git" },
})

vim.lsp.enable("ordonnanz")