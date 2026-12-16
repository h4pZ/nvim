local ts = require "nvim-treesitter"

ts.setup()

local ensure_installed = {
  "vim",
  "lua",
  "vimdoc",
  "html",
  "css",
  "python",
  "go",
  "gomod",
  "gosum",
  "gowork",
  "c",
  "cpp",
  "markdown",
  "markdown_inline",
}

local function is_missing(lang)
  return #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) == 0
end

local to_install = vim.tbl_filter(is_missing, ensure_installed)
if #to_install > 0 then
  ts.install(to_install)
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_treesitter_start", { clear = true }),
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})
