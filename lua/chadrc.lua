-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "rosepine",
  transparency = true,
  hl_add = {
    TabLine = { bg = "NONE" },
    TabLineFill = { bg = "NONE" },
    TabLineSel = { bg = "NONE" },
  },
  hl_override = {
    NvDashAscii = { fg = "#f70067", bg = "black" },

    TelescopePromptPrefix = { fg = "purple" },
    TelescopePromptTitle = { bg = "purple" },
    TelescopeResultsTitle = { fg = "white" },

    TbBufOn = { bg = "one_bg" },
    TbBufOnClose = { bg = "one_bg" },
    TbBufOnModified = { bg = "one_bg" },
    TbLineBufOffModified = { fg = "orange" },
    TbLineBufOnClose = { fg = "white" },
    TbLineCloseAllBufsBtn = { fg = "orange" },

    St_LspStatus = { fg = "white", bg = "base00" },
    St_cwd_icon = { bg = "purple" },
    St_cwd_sep = { fg = "purple" },
    St_NormalMode = { bg = "vibrant_green" },
    St_NormalModeSep = { fg = "vibrant_green" },
    St_InsertMode = { bg = "cyan" },
    St_InsertModeSep = { fg = "cyan" },
    St_VisualMode = { bg = "lavender" },
    St_VisualModeSep = { fg = "lavender" },
    St_ReplaceMode = { bg = "#f70067" },
    St_ReplaceModeSep = { fg = "#f70067" },

    NvimTreeEmptyFolderName = { fg = "sun" },
    NvimTreeFolderIcon = { fg = "sun" },
    NvimTreeFolderName = { fg = "sun" },
    NvimTreeFolderArrowOpen = { fg = "sun" },
    NvimTreeOpenedFolderName = { fg = "orange" },
    NvimTreeRootFolder = { fg = "pink" },
    NvimTreeGitDeleted = { fg = "pink" },

    MasonHeader = { bg = "orange" },
  },
}

M.ui = {
  tabufline = { order = { "treeOffset", "buffers", "tabs" } },
  statusline = {
    theme = "minimal",
  },
}

M.nvdash = {
  -- snacks.dashboard handles the startup screen; keep nvdash available via :Nvdash
  load_on_startup = false,
  header = {
    "            ⠀⠀⣀⣤⡤⠀⠀⠀⠀⠀⠀    ⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "       ⠀⠀⠀⢀⣾⣿⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "       ⠀⠀⣠⣾⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⢸⠛⠉⢹⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡠⠄⠠⣀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⡘⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⣠⠖⠉⠀⠀⠀⣾⣿⣦⡀⠀⠀⠀⠀⠀",
    "      ⠀⠀⡇⠀⠀⠀⢡⠄⠀⠀⣀⣀⣀⣠⠊⠀⠀⠀⠀⡠⠞⠛⠛⠛⠛⠀⠀⠀⠀⠀",
    "      ⠀⠀⢃⠀⠀⠀⠀⠗⠚⠉⠉⠀⠈⠁⠀⠀⠀⢀⡔⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⠸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣶⣄⠲⡎⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⠀⠃⠀⠀⢠⣤⡀⠀⠀⠀⠀⣿⣿⣿⠀⠘⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⠀⡆⠀⠀⣿⣿⡇⠀⠀⠀⠀⠈⠛⠉⣴⣆⢹⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⠀⣇⢰⡧⣉⡉⠀⠀⢀⡀⠀⣀⣀⣠⣿⡷⢠⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⠀⢻⠘⠃⠈⠻⢦⠞⠋⠙⠺⠋⠉⠉⠉⢡⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⠀⠀⠳⢄⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣀⠀",
    "      ⠀⠀⠀⠀⠀⠀⠈⠁⢲⡄⠀⠀⠀⠀⠀⠀⠘⡆⠀⠀⠀⣀⣤⣴⣶⣿⣿⣿⣿⡇",
    "        ⠀⠀⠀⠀⠀⡰⠋⠀⠀⠀⠀⠀⠀⠀⠀⢿⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⠃",
    "       ⠀⠀⠀⠀⢀⡞⠁⠀⠀⣾⠀⠀⣶⠀⠀⠀⢸⣦⣴⣿⣿⣿⠛⠉⠉⠉⠉⠁⠀",
    "      ⠀⠀⢀⣀⡰⠏⠀⠀⠀⠀⠉⠀⠈⠋⠀⠀⠀⠘⣿⣿⣿⠛⠋⠀⠀⠀⠀⠀⠀⠀",
    "      ⠰⣮⣉⣀⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⣿⡋⠀⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠈⠉⠻⠥⠤⢤⣶⢄⠀⢀⣠⣄⠀⠀⢠⣶⣤⣄⠈⠑⡄⠀⠀⠀⠀⠀⠀⠀⠀",
    "      ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠁⠈⠋⠁⠠⠁⠀⠈⠁⠀⠀⠀⠀⠀⠀     ",
    "                                    ",
    "            『ミミッキュ』          ",
  },
  buttons = {
    { txt = "  Find File", keys = "ff", cmd = "Telescope find_files" },
    { txt = "  Projects", keys = "P", cmd = "Telescope projects" },
    { txt = "󰈚  Recent Files", keys = "fo", cmd = "Telescope oldfiles" },
    { txt = "󰈭  Find Word", keys = "fw", cmd = "Telescope live_grep" },
    { txt = "  Bookmarks", keys = "ma", cmd = "Telescope marks" },
    { txt = "  Themes", keys = "th", cmd = "lua require('nvchad.themes').open()" },
  },
}

return M
