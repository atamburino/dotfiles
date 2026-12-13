require("nvchad.configs.lspconfig").defaults()

local servers = {
  "html",
  "cssls",
  "ts_ls", -- TypeScript / JavaScript
  "pyright", -- Python
  "jsonls",
  "yamlls",
  "dockerls", -- Dockerfile
  "docker_compose_language_service",
  "powershell_es",
  "csharp_ls", -- C#
}

-- PowerShell Editor Services needs to know where Mason installed it
vim.lsp.config("powershell_es", {
  bundle_path = vim.fn.stdpath "data" .. "/mason/packages/powershell-editor-services",
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
