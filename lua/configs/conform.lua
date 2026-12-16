local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_format" },
    go = { "gofmt" },
    rust = { "rustfmt" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    css = { "prettier" },
    html = { "prettier" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    svelte = { "prettier" },
    json = { "prettier" },
    markdown = { "prettier" },
  },

  default_format_opts = {
    lsp_format = "fallback",
  },

  -- format_on_save = {
  --   timeout_ms = 500,
  --   lsp_format = "fallback",
  -- },
}

require("conform").setup(options)
