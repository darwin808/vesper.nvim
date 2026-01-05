-- Vesper colorscheme palette
-- Warm, eye-friendly colors optimized for all-day terminal use

local M = {}

M.colors = {
  -- Background Layer
  bg0 = "#1a1816", -- deepest background
  bg1 = "#24211e", -- main editor background
  bg2 = "#2e2a27", -- selection/visual
  bg3 = "#3a3530", -- UI elements, line numbers
  bg4 = "#46413b", -- comments, disabled

  -- Foreground Layer
  fg0 = "#e5d9c7", -- brightest text (titles)
  fg1 = "#d4c8b6", -- main text
  fg2 = "#b8ad9d", -- secondary text
  fg3 = "#8c8278", -- muted text
  fg4 = "#6d645c", -- very muted (line numbers)

  -- Accent Colors (Warm-Shifted & Desaturated)
  red = "#c47067",    -- errors, deletions (soft coral)
  orange = "#c98f5f", -- warnings, constants
  yellow = "#b8a560", -- types, classes (muted gold)
  green = "#7fa65c",  -- strings, additions (sage)
  cyan = "#6ba89a",   -- functions (soft teal - replaces blue)
  blue = "#7d9bab",   -- keywords (very muted, minimal use)
  purple = "#a689a8", -- special (soft lavender)
  pink = "#b8878f",   -- punctuation, operators

  -- Bright variants (for terminal)
  bright_red = "#d4807a",
  bright_orange = "#d99f6f",
  bright_yellow = "#c8b570",
  bright_green = "#8fb66c",
  bright_cyan = "#7bb8aa",
  bright_blue = "#8dabbb",
  bright_purple = "#b699b8",
  bright_pink = "#c897a0",

  -- Special
  none = "NONE",
}

-- Diagnostic colors (aliases for clarity)
M.colors.error = M.colors.red
M.colors.warn = M.colors.orange
M.colors.info = M.colors.cyan
M.colors.hint = M.colors.fg3

-- Git colors
M.colors.git_add = M.colors.green
M.colors.git_change = M.colors.yellow
M.colors.git_delete = M.colors.red

return M
