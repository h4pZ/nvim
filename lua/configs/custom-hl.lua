local M = {}

local function resolve_base46_color(color)
  if type(color) ~= "string" then
    return nil
  end
  if color:sub(1, 1) == "#" or color == "NONE" or color == "none" then
    return color
  end
  local ok, base46 = pcall(require, "base46")
  if ok then
    local ok30, base30 = pcall(base46.get_theme_tb, "base_30")
    if ok30 and base30 and base30[color] then
      return base30[color]
    end
    local ok16, base16 = pcall(base46.get_theme_tb, "base_16")
    if ok16 and base16 and base16[color] then
      return base16[color]
    end
  end
  return nil
end

local function apply_active_buf_hl()
  local ok, chadrc = pcall(require, "chadrc")
  local override = ok and chadrc.base46 and chadrc.base46.hl_override or {}

  for _, group in ipairs({ "TbBufOn", "TbBufOnClose", "TbBufOnModified" }) do
    local spec = override[group]
    if spec and spec.bg then
      local bg = resolve_base46_color(spec.bg)
      if bg then
        local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
        hl.bg = bg
        vim.api.nvim_set_hl(0, group, hl)
      end
    end
  end
end

function M.set_custom_hl()
  vim.cmd('hi CursorLineNr guifg=#a8f9c4')
  vim.cmd('hi DapBreakpoint guifg=#f70067')
  vim.cmd('hi DapBreakpointCondition guifg=#f70067')
  vim.cmd('hi DapUIScope guifg=#8cd7ff')
  vim.cmd('hi DapUIType guifg=#aeb1ff')
  vim.cmd('hi DapUIModifiedValue guifg=#8cd7ff')
  vim.cmd('hi DapUIDecoration guifg=#8cd7ff')
  vim.cmd('hi DapUIThread guifg=#a8f9c4')
  vim.cmd('hi DapUIStoppedThread guifg=#8cd7ff')
  vim.cmd('hi DapUISource guifg=#aeb1ff')
  vim.cmd('hi DapUILineNumber guifg=#8cd7ff')
  vim.cmd('hi DapUIFloatBorder guifg=#f70067')
  vim.cmd('hi DapUIWatchesValue guifg=#a8f9c4')
  vim.cmd('hi DapUIBreakpointsPath guifg=#8cd7ff')
  vim.cmd('hi DapUIBreakpointsInfo guifg=#a8f9c4')
  vim.cmd('hi DapUIBreakpointsCurrentLine guifg=#a8f9c4')
  vim.cmd('hi DapUIBreakpointsLine guifg=#8cd7ff')

  vim.cmd('hi WhichKey guifg=#F8BD96')
  vim.cmd('hi WhichKeyBorder guifg=#F8BD96')
  vim.cmd('hi WhichKeyDesc guifg=#ffffff')
  vim.cmd('hi WhichKeyGroup guifg=#c7d1ff')
  vim.cmd('hi WhichKeyValue guifg=#c7d1ff')

  -- UFO Preview window highlights
  vim.cmd('hi UfoPreviewNormal guibg=#262431')
  vim.cmd('hi UfoPreviewBorder guifg=#a8f9c4')

  vim.cmd('hi SnacksDashboardHeader guifg=#f70067')
  vim.cmd('hi SnacksDashboardDesc guifg=#ebbcba')
  vim.cmd('hi SnacksDashboardIcon guifg=#ebbcba')
  vim.cmd('hi SnacksDashboardKey guifg=#f6c177')
  vim.cmd('hi SnacksDashboardFooter guifg=#f6c177')
  vim.cmd('hi SnacksDashboardNormal guifg=#f6c177')
  vim.cmd('hi SnacksDashboardSpecial guifg=#e0def4')

  -- vim.cmd('hi Normal guibg=#11111b')
  vim.cmd('hi @comment guifg=#7c7a8e')
  vim.cmd('hi LineNr guifg=#7c7a8e')

  vim.api.nvim_set_hl(0, 'TabLine', { bg = 'NONE' })
  vim.api.nvim_set_hl(0, 'TabLineFill', { bg = 'NONE' })
  vim.api.nvim_set_hl(0, 'TabLineSel', { bg = 'NONE' })

  apply_active_buf_hl()

  -- Re-apply once NvChad lazy-loads the tabufline highlights
  if vim.o.showtabline ~= 2 then
    local group = vim.api.nvim_create_augroup('CustomTablineHl', { clear = true })
    vim.api.nvim_create_autocmd({ 'BufNew', 'BufNewFile', 'BufRead', 'TabEnter', 'TermOpen' }, {
      group = group,
      callback = function()
        if vim.o.showtabline == 2 then
          apply_active_buf_hl()
          vim.cmd('redrawtabline')
          vim.api.nvim_del_augroup_by_id(group)
        end
      end,
    })
  end
end

return M
