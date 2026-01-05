-- Vesper colorscheme palette
-- Ultra-muted, near-monochromatic for 20+ hour coding sessions
-- Only 3 accent colors to minimize eye adjustment fatigue

local M = {}

M.colors = {
  -- Background Layer (slightly elevated luminance to reduce pupil strain)
  bg0 = "#252220", -- deepest background (floats, sidebars)
  bg1 = "#2d2a26", -- main editor background
  bg2 = "#363330", -- selection/visual
  bg3 = "#403d39", -- UI elements, active line
  bg4 = "#4a4743", -- subtle highlights

  -- Foreground Layer (significantly muted for low contrast ~4:1)
  fg0 = "#b8b0a6", -- brightest text (titles, headings only)
  fg1 = "#a89f94", -- main text
  fg2 = "#918981", -- secondary text (types, less important)
  fg3 = "#7a736c", -- muted text (operators, punctuation)
  fg4 = "#635d57", -- very muted (comments, line numbers)

  -- ONLY 3 Accent Colors (ultra-desaturated)
  -- These are the only colors that stand out - use sparingly
  accent1 = "#7a9e8e", -- functions, links, info (muted teal)
  accent2 = "#8a9a70", -- strings, additions, success (muted sage)
  accent3 = "#a87a72", -- errors, deletions, warnings (muted coral)

  -- Bright variants (for terminal only - still muted)
  bright_accent1 = "#8aae9e",
  bright_accent2 = "#9aaa80",
  bright_accent3 = "#b88a82",

  -- Special
  none = "NONE",
}

-- Semantic aliases
local c = M.colors

-- Functions, methods, links
c.func = c.accent1
c.link = c.accent1
c.info = c.accent1
c.cyan = c.accent1 -- compatibility

-- Strings, success states
c.string = c.accent2
c.git_add = c.accent2
c.green = c.accent2 -- compatibility

-- Errors, warnings, deletions
c.error = c.accent3
c.warn = c.accent3
c.git_delete = c.accent3
c.red = c.accent3 -- compatibility

-- Everything else maps to foreground shades (near-monochrome)
c.keyword = c.fg1     -- same as text
c.type = c.fg2        -- slightly dimmer
c.constant = c.fg2    -- slightly dimmer
c.operator = c.fg3    -- muted
c.punctuation = c.fg3 -- muted
c.comment = c.fg4     -- most muted
c.hint = c.fg4        -- non-distracting

-- Git change uses a blend
c.git_change = c.fg2

-- Compatibility aliases for plugins
c.orange = c.accent3
c.yellow = c.fg2
c.blue = c.accent1
c.purple = c.fg2
c.pink = c.fg3

c.bright_red = c.bright_accent3
c.bright_green = c.bright_accent2
c.bright_cyan = c.bright_accent1
c.bright_yellow = c.fg1
c.bright_blue = c.bright_accent1
c.bright_purple = c.fg2
c.bright_pink = c.fg3
c.bright_orange = c.bright_accent3

return M
