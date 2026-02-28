require("mason").setup()
require("mason-lspconfig").setup({
  "gopls",
  "clangd",
  "ts_ls",
  "lua_ls",
  "svelte-language-server",
})
