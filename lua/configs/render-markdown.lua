local markdown_cfg = {
  file_types = { 'markdown' },
  completions = {
    blink = { enabled = true },
  },
}

require('render-markdown').setup(markdown_cfg)
