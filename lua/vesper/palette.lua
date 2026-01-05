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

  -- Foreground Layer (readable but still warm ~6:1 contrast)
  fg0 = "#d4c9bb", -- brightest text (titles, headings only)
  fg1 = "#c4b9ab", -- main text (much brighter now)
  fg2 = "#a89d8f", -- secondary text (types, less important)
  fg3 = "#8c8275", -- muted text (operators, punctuation)
  fg4 = "#6d6459", -- very muted (comments, line numbers)

  -- ONLY 3 Accent Colors (visible but not harsh)
  -- These are the only colors that stand out - use sparingly
  accent1 = "#8ab8a8", -- functions, links, info (visible teal)
  accent2 = "#a4b882", -- strings, additions, success (visible sage)
  accent3 = "#c4908a", -- errors, deletions, warnings (visible coral)

  -- Bright variants (for terminal)
  bright_accent1 = "#9ac8b8",
  bright_accent2 = "#b4c892",
  bright_accent3 = "#d4a09a",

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
