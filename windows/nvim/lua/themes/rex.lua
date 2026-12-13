-- Custom theme matching the Rex terminal palette
---@type Base46Table
local M = {}

-- stylua: ignore
M.base_30 = {
  white         = "#d6d2cc", -- text
  darker_black  = "#111111",
  black         = "#161616", -- terminal background
  black2        = "#1c1c1b", -- surface hover
  one_bg        = "#1f1f1e",
  one_bg2       = "#2a2928",
  one_bg3       = "#3a3835", -- selection
  grey          = "#464544", -- divider
  grey_fg       = "#5e5b57",
  grey_fg2      = "#6e6b67",
  light_grey    = "#868480", -- muted text
  red           = "#d9694a",
  baby_pink     = "#e8806a",
  pink          = "#c4a5bb",
  line          = "#262625",
  green         = "#9aab84",
  vibrant_green = "#aebf98",
  nord_blue     = "#e05d3a", -- accent (statusline mode, highlights)
  blue          = "#8ea3b8",
  yellow        = "#d4b57e",
  sun           = "#e2c690",
  purple        = "#b392aa",
  dark_purple   = "#a3849a",
  teal          = "#92ada6",
  orange        = "#e05d3a", -- accent
  cyan          = "#a7c2bb",
  statusline_bg = "#131313", -- surface
  lightbg       = "#262625",
  pmenu_bg      = "#e05d3a", -- accent
  folder_bg     = "#8ea3b8",
}

-- stylua: ignore
M.base_16 = {
  base00 = "#161616", -- background
  base01 = "#1c1c1b",
  base02 = "#3a3835", -- selection
  base03 = "#5e5b57", -- comments
  base04 = "#868480",
  base05 = "#d6d2cc", -- text
  base06 = "#e4e0da",
  base07 = "#efece7",
  base08 = "#d9694a", -- variables, tags
  base09 = "#e05d3a", -- numbers, constants
  base0A = "#d4b57e", -- types, classes
  base0B = "#9aab84", -- strings
  base0C = "#92ada6", -- escapes, regex
  base0D = "#8ea3b8", -- functions
  base0E = "#b392aa", -- keywords
  base0F = "#a3849a",
}

M.type = "dark"

M = require("base46").override_theme(M, "rex")

return M
