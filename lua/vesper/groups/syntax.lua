-- Vesper syntax highlights (Treesitter & Vim)
-- Ultra-muted, near-monochromatic for marathon coding
-- Only functions, strings, and errors get accent colors

local M = {}

function M.get(c, opts)
  return {
    -- Standard Vim Syntax (near-monochrome)
    Comment = { fg = c.fg4 },
    Constant = { fg = c.fg2 },
    String = { fg = c.accent2 },        -- ACCENT: strings stand out
    Character = { fg = c.accent2 },
    Number = { fg = c.fg2 },
    Boolean = { fg = c.fg2 },
    Float = { fg = c.fg2 },
    Identifier = { fg = c.fg1 },
    Function = { fg = c.accent1 },      -- ACCENT: functions stand out
    Statement = { fg = c.fg1 },
    Conditional = { fg = c.fg1 },
    Repeat = { fg = c.fg1 },
    Label = { fg = c.fg1 },
    Operator = { fg = c.fg3 },
    Keyword = { fg = c.fg1 },
    Exception = { fg = c.fg1 },
    PreProc = { fg = c.fg2 },
    Include = { fg = c.fg2 },
    Define = { fg = c.fg2 },
    Macro = { fg = c.fg2 },
    PreCondit = { fg = c.fg2 },
    Type = { fg = c.fg2 },
    StorageClass = { fg = c.fg2 },
    Structure = { fg = c.fg2 },
    Typedef = { fg = c.fg2 },
    Special = { fg = c.fg2 },
    SpecialChar = { fg = c.fg3 },
    Tag = { fg = c.accent1 },
    Delimiter = { fg = c.fg3 },
    SpecialComment = { fg = c.fg4 },
    Debug = { fg = c.accent3 },
    Underlined = { underline = true },
    Ignore = { fg = c.bg4 },
    Error = { fg = c.accent3 },         -- ACCENT: errors visible
    Todo = { fg = c.bg1, bg = c.fg2 },

    -- Treesitter (near-monochrome with strategic accents)
    ["@variable"] = { fg = c.fg1 },
    ["@variable.builtin"] = { fg = c.fg2 },
    ["@variable.parameter"] = { fg = c.fg1 },
    ["@variable.member"] = { fg = c.fg1 },

    ["@constant"] = { fg = c.fg2 },
    ["@constant.builtin"] = { fg = c.fg2 },
    ["@constant.macro"] = { fg = c.fg2 },

    ["@module"] = { fg = c.fg1 },
    ["@module.builtin"] = { fg = c.fg2 },
    ["@label"] = { fg = c.fg1 },

    ["@string"] = { fg = c.accent2 },           -- ACCENT
    ["@string.documentation"] = { fg = c.fg4 },
    ["@string.regexp"] = { fg = c.fg2 },
    ["@string.escape"] = { fg = c.fg3 },
    ["@string.special"] = { fg = c.fg3 },
    ["@string.special.symbol"] = { fg = c.fg2 },
    ["@string.special.url"] = { fg = c.accent1, underline = true },

    ["@character"] = { fg = c.accent2 },        -- ACCENT
    ["@character.special"] = { fg = c.fg3 },

    ["@boolean"] = { fg = c.fg2 },
    ["@number"] = { fg = c.fg2 },
    ["@number.float"] = { fg = c.fg2 },

    ["@type"] = { fg = c.fg2 },
    ["@type.builtin"] = { fg = c.fg2 },
    ["@type.definition"] = { fg = c.fg2 },
    ["@type.qualifier"] = { fg = c.fg1 },

    ["@attribute"] = { fg = c.fg2 },
    ["@property"] = { fg = c.fg1 },

    ["@function"] = { fg = c.accent1 },         -- ACCENT
    ["@function.builtin"] = { fg = c.accent1 }, -- ACCENT
    ["@function.call"] = { fg = c.accent1 },    -- ACCENT
    ["@function.macro"] = { fg = c.fg2 },
    ["@function.method"] = { fg = c.accent1 },  -- ACCENT
    ["@function.method.call"] = { fg = c.accent1 }, -- ACCENT

    ["@constructor"] = { fg = c.fg2 },

    ["@operator"] = { fg = c.fg3 },

    ["@keyword"] = { fg = c.fg1 },
    ["@keyword.coroutine"] = { fg = c.fg1 },
    ["@keyword.function"] = { fg = c.fg1 },
    ["@keyword.operator"] = { fg = c.fg1 },
    ["@keyword.import"] = { fg = c.fg2 },
    ["@keyword.storage"] = { fg = c.fg1 },
    ["@keyword.repeat"] = { fg = c.fg1 },
    ["@keyword.return"] = { fg = c.fg1 },
    ["@keyword.debug"] = { fg = c.accent3 },    -- ACCENT (debug = attention)
    ["@keyword.exception"] = { fg = c.fg1 },
    ["@keyword.conditional"] = { fg = c.fg1 },
    ["@keyword.conditional.ternary"] = { fg = c.fg1 },
    ["@keyword.directive"] = { fg = c.fg2 },
    ["@keyword.directive.define"] = { fg = c.fg2 },

    ["@punctuation.delimiter"] = { fg = c.fg3 },
    ["@punctuation.bracket"] = { fg = c.fg3 },
    ["@punctuation.special"] = { fg = c.fg3 },

    ["@comment"] = { fg = c.fg4 },
    ["@comment.documentation"] = { fg = c.fg4 },
    ["@comment.error"] = { fg = c.accent3 },    -- ACCENT
    ["@comment.warning"] = { fg = c.accent3 }, -- ACCENT
    ["@comment.todo"] = { fg = c.bg1, bg = c.fg3 },
    ["@comment.note"] = { fg = c.bg1, bg = c.fg4 },

    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = c.fg0, bold = true },
    ["@markup.quote"] = { fg = c.fg3 },
    ["@markup.math"] = { fg = c.fg2 },
    ["@markup.environment"] = { fg = c.fg2 },
    ["@markup.link"] = { fg = c.accent1 },      -- ACCENT
    ["@markup.link.label"] = { fg = c.accent1 },
    ["@markup.link.url"] = { fg = c.accent1, underline = true },
    ["@markup.raw"] = { fg = c.accent2 },       -- ACCENT (code = string-like)
    ["@markup.raw.block"] = { fg = c.fg1 },
    ["@markup.list"] = { fg = c.fg3 },
    ["@markup.list.checked"] = { fg = c.accent2 },
    ["@markup.list.unchecked"] = { fg = c.fg3 },

    ["@diff.plus"] = { fg = c.accent2 },        -- ACCENT
    ["@diff.minus"] = { fg = c.accent3 },       -- ACCENT
    ["@diff.delta"] = { fg = c.fg2 },

    ["@tag"] = { fg = c.accent1 },              -- ACCENT (HTML tags = function-like)
    ["@tag.attribute"] = { fg = c.fg2 },
    ["@tag.delimiter"] = { fg = c.fg3 },

    -- Language-specific
    ["@tag.javascript"] = { fg = c.accent1 },
    ["@tag.tsx"] = { fg = c.accent1 },
    ["@constructor.lua"] = { fg = c.fg1 },
  }
end

return M
