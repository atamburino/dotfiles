local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    cs = { "csharpier" },
    python = { "ruff_format" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    yaml = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    html = { "prettier" },
    markdown = { "prettier" },
  },

  -- Format when YOU save (:w or Ctrl+S), never on autosave,
  -- so code doesn't jump around while you're mid-edit.
  format_on_save = function()
    if vim.g.autosaving then
      return nil
    end
    return { timeout_ms = 2000, lsp_format = "fallback" }
  end,
}

return options
