return function(opts)
  return vim.tbl_deep_extend("force", opts or {}, {
    snippets = {
      preset = "luasnip",
    },

    keymap = {
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-y>"] = {},
      ["<C-e>"] = { "hide", "fallback" },
      ["<C-s>"] = {
        function(cmp)
          cmp.show { providers = { "snippets" } }
        end,
      },
      ["<CR>"] = { "accept", "fallback" },
      ["<Tab>"] = {
        "select_next",
        "snippet_forward",
        function()
          local ok, neogen = pcall(require, "neogen")
          if ok and neogen.jumpable() then
            neogen.jump_next()
            return true
          end
        end,
        "fallback",
      },
      ["<S-Tab>"] = {
        "select_prev",
        "snippet_backward",
        function()
          local ok, neogen = pcall(require, "neogen")
          if ok and neogen.jumpable(true) then
            neogen.jump_prev()
            return true
          end
        end,
        "fallback",
      },
    },

    completion = {
      list = {
        selection = {
          preselect = true,
          auto_insert = false,
        },
      },
      ghost_text = {
        enabled = true,
      },
    },
  })
end
