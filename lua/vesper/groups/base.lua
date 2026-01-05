-- Vesper base editor highlights
-- Ultra-muted for marathon coding sessions

local M = {}

function M.get(c, opts)
  local transparent = opts.transparent

  return {
    -- Editor
    Normal = { fg = c.fg1, bg = transparent and c.none or c.bg1 },
    NormalNC = { fg = c.fg1, bg = transparent and c.none or (opts.dim_inactive and c.bg0 or c.bg1) },
    NormalFloat = { fg = c.fg1, bg = c.bg0 },
    FloatBorder = { fg = c.fg4, bg = c.bg0 },
    FloatTitle = { fg = c.fg0, bg = c.bg0 },
    ColorColumn = { bg = c.bg2 },
    Cursor = { fg = c.bg1, bg = c.fg1 },
    CursorColumn = { bg = c.bg2 },
    CursorLine = { bg = transparent and c.none or c.bg2 },
    CursorLineNr = { fg = c.fg0 },
    LineNr = { fg = c.fg4 },
    SignColumn = { fg = c.fg4, bg = transparent and c.none or c.bg1 },
    VertSplit = { fg = c.bg3 },
    WinSeparator = { fg = c.bg3 },
    Folded = { fg = c.fg3, bg = c.bg2 },
    FoldColumn = { fg = c.fg4, bg = transparent and c.none or c.bg1 },
    NonText = { fg = c.bg4 },
    SpecialKey = { fg = c.bg4 },
    Whitespace = { fg = c.bg3 },
    EndOfBuffer = { fg = c.bg2 },

    -- Search & Selection (muted)
    Visual = { bg = c.bg3 },
    VisualNOS = { bg = c.bg3 },
    Search = { fg = c.bg1, bg = c.fg2 },
    IncSearch = { fg = c.bg1, bg = c.fg1 },
    CurSearch = { fg = c.bg1, bg = c.fg1 },
    Substitute = { fg = c.bg1, bg = c.accent3 },

    -- Popup Menu
    Pmenu = { fg = c.fg1, bg = c.bg0 },
    PmenuSel = { fg = c.fg0, bg = c.bg3 },
    PmenuSbar = { bg = c.bg2 },
    PmenuThumb = { bg = c.bg4 },

    -- Status & Tab Lines
    StatusLine = { fg = c.fg1, bg = c.bg0 },
    StatusLineNC = { fg = c.fg4, bg = c.bg0 },
    TabLine = { fg = c.fg3, bg = c.bg0 },
    TabLineFill = { bg = c.bg0 },
    TabLineSel = { fg = c.fg0, bg = c.bg2 },
    WinBar = { fg = c.fg1, bg = transparent and c.none or c.bg1 },
    WinBarNC = { fg = c.fg4, bg = transparent and c.none or c.bg0 },

    -- Messages (muted - only errors use accent)
    ModeMsg = { fg = c.fg1 },
    MoreMsg = { fg = c.fg2 },
    Question = { fg = c.fg2 },
    WarningMsg = { fg = c.accent3 },
    ErrorMsg = { fg = c.accent3 },

    -- Diff (only add/delete use accents)
    DiffAdd = { fg = c.accent2, bg = c.bg2 },
    DiffChange = { fg = c.fg2, bg = c.bg2 },
    DiffDelete = { fg = c.accent3, bg = c.bg2 },
    DiffText = { fg = c.fg1, bg = c.bg3 },
    diffAdded = { fg = c.accent2 },
    diffChanged = { fg = c.fg2 },
    diffRemoved = { fg = c.accent3 },
    diffFile = { fg = c.fg2 },
    diffIndexLine = { fg = c.fg2 },
    diffLine = { fg = c.fg3 },

    -- Spell (very subtle)
    SpellBad = { sp = c.accent3, undercurl = true },
    SpellCap = { sp = c.fg2, undercurl = true },
    SpellLocal = { sp = c.fg3, undercurl = true },
    SpellRare = { sp = c.fg3, undercurl = true },

    -- Misc
    Directory = { fg = c.accent1 },
    Title = { fg = c.fg0 },
    Conceal = { fg = c.fg4 },
    MatchParen = { fg = c.fg0, bg = c.bg4 },
    WildMenu = { fg = c.fg0, bg = c.bg3 },
    QuickFixLine = { bg = c.bg2 },
    debugPC = { bg = c.bg2 },
    debugBreakpoint = { fg = c.accent3, bg = c.bg2 },
  }
end

return M
