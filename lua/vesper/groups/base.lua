-- Vesper base editor highlights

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
    EndOfBuffer = { fg = c.bg3 },

    -- Search & Selection
    Visual = { bg = c.bg3 },
    VisualNOS = { bg = c.bg3 },
    Search = { fg = c.bg1, bg = c.yellow },
    IncSearch = { fg = c.bg1, bg = c.orange },
    CurSearch = { fg = c.bg1, bg = c.orange },
    Substitute = { fg = c.bg1, bg = c.red },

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

    -- Messages
    ModeMsg = { fg = c.fg1 },
    MoreMsg = { fg = c.cyan },
    Question = { fg = c.cyan },
    WarningMsg = { fg = c.orange },
    ErrorMsg = { fg = c.red },

    -- Diff
    DiffAdd = { fg = c.green, bg = c.bg2 },
    DiffChange = { fg = c.yellow, bg = c.bg2 },
    DiffDelete = { fg = c.red, bg = c.bg2 },
    DiffText = { fg = c.orange, bg = c.bg3 },
    diffAdded = { fg = c.green },
    diffChanged = { fg = c.yellow },
    diffRemoved = { fg = c.red },
    diffFile = { fg = c.cyan },
    diffIndexLine = { fg = c.purple },
    diffLine = { fg = c.fg3 },

    -- Spell
    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.yellow, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.purple, undercurl = true },

    -- Misc
    Directory = { fg = c.cyan },
    Title = { fg = c.fg0 },
    Conceal = { fg = c.fg4 },
    MatchParen = { fg = c.orange, bg = c.bg3 },
    WildMenu = { fg = c.fg0, bg = c.bg3 },
    QuickFixLine = { bg = c.bg2 },
    debugPC = { bg = c.bg2 },
    debugBreakpoint = { fg = c.red, bg = c.bg2 },
  }
end

return M
