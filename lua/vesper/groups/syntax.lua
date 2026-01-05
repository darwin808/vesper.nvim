-- Vesper syntax highlights (Treesitter & Vim)

local M = {}

function M.get(c, opts)
  return {
    -- Standard Vim Syntax
    Comment = { fg = c.fg4 },
    Constant = { fg = c.orange },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.orange },
    Boolean = { fg = c.orange },
    Float = { fg = c.orange },
    Identifier = { fg = c.fg1 },
    Function = { fg = c.cyan },
    Statement = { fg = c.blue },
    Conditional = { fg = c.blue },
    Repeat = { fg = c.blue },
    Label = { fg = c.blue },
    Operator = { fg = c.pink },
    Keyword = { fg = c.blue },
    Exception = { fg = c.blue },
    PreProc = { fg = c.purple },
    Include = { fg = c.purple },
    Define = { fg = c.purple },
    Macro = { fg = c.purple },
    PreCondit = { fg = c.purple },
    Type = { fg = c.yellow },
    StorageClass = { fg = c.yellow },
    Structure = { fg = c.yellow },
    Typedef = { fg = c.yellow },
    Special = { fg = c.purple },
    SpecialChar = { fg = c.purple },
    Tag = { fg = c.cyan },
    Delimiter = { fg = c.pink },
    SpecialComment = { fg = c.fg3 },
    Debug = { fg = c.red },
    Underlined = { underline = true },
    Ignore = { fg = c.bg4 },
    Error = { fg = c.red },
    Todo = { fg = c.bg1, bg = c.yellow },

    -- Treesitter
    ["@variable"] = { fg = c.fg1 },
    ["@variable.builtin"] = { fg = c.orange },
    ["@variable.parameter"] = { fg = c.fg2 },
    ["@variable.member"] = { fg = c.fg1 },

    ["@constant"] = { fg = c.orange },
    ["@constant.builtin"] = { fg = c.orange },
    ["@constant.macro"] = { fg = c.purple },

    ["@module"] = { fg = c.fg1 },
    ["@module.builtin"] = { fg = c.orange },
    ["@label"] = { fg = c.blue },

    ["@string"] = { fg = c.green },
    ["@string.documentation"] = { fg = c.green },
    ["@string.regexp"] = { fg = c.orange },
    ["@string.escape"] = { fg = c.purple },
    ["@string.special"] = { fg = c.purple },
    ["@string.special.symbol"] = { fg = c.orange },
    ["@string.special.url"] = { fg = c.cyan, underline = true },

    ["@character"] = { fg = c.green },
    ["@character.special"] = { fg = c.purple },

    ["@boolean"] = { fg = c.orange },
    ["@number"] = { fg = c.orange },
    ["@number.float"] = { fg = c.orange },

    ["@type"] = { fg = c.yellow },
    ["@type.builtin"] = { fg = c.yellow },
    ["@type.definition"] = { fg = c.yellow },
    ["@type.qualifier"] = { fg = c.blue },

    ["@attribute"] = { fg = c.purple },
    ["@property"] = { fg = c.fg1 },

    ["@function"] = { fg = c.cyan },
    ["@function.builtin"] = { fg = c.cyan },
    ["@function.call"] = { fg = c.cyan },
    ["@function.macro"] = { fg = c.purple },
    ["@function.method"] = { fg = c.cyan },
    ["@function.method.call"] = { fg = c.cyan },

    ["@constructor"] = { fg = c.yellow },

    ["@operator"] = { fg = c.pink },

    ["@keyword"] = { fg = c.blue },
    ["@keyword.coroutine"] = { fg = c.blue },
    ["@keyword.function"] = { fg = c.blue },
    ["@keyword.operator"] = { fg = c.blue },
    ["@keyword.import"] = { fg = c.purple },
    ["@keyword.storage"] = { fg = c.blue },
    ["@keyword.repeat"] = { fg = c.blue },
    ["@keyword.return"] = { fg = c.blue },
    ["@keyword.debug"] = { fg = c.red },
    ["@keyword.exception"] = { fg = c.blue },
    ["@keyword.conditional"] = { fg = c.blue },
    ["@keyword.conditional.ternary"] = { fg = c.blue },
    ["@keyword.directive"] = { fg = c.purple },
    ["@keyword.directive.define"] = { fg = c.purple },

    ["@punctuation.delimiter"] = { fg = c.pink },
    ["@punctuation.bracket"] = { fg = c.fg2 },
    ["@punctuation.special"] = { fg = c.pink },

    ["@comment"] = { fg = c.fg4 },
    ["@comment.documentation"] = { fg = c.fg3 },
    ["@comment.error"] = { fg = c.red, bg = c.bg2 },
    ["@comment.warning"] = { fg = c.orange, bg = c.bg2 },
    ["@comment.todo"] = { fg = c.bg1, bg = c.yellow },
    ["@comment.note"] = { fg = c.bg1, bg = c.cyan },

    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = c.fg0, bold = true },
    ["@markup.quote"] = { fg = c.fg3, italic = true },
    ["@markup.math"] = { fg = c.orange },
    ["@markup.environment"] = { fg = c.purple },
    ["@markup.link"] = { fg = c.cyan },
    ["@markup.link.label"] = { fg = c.cyan },
    ["@markup.link.url"] = { fg = c.cyan, underline = true },
    ["@markup.raw"] = { fg = c.green },
    ["@markup.raw.block"] = { fg = c.fg1 },
    ["@markup.list"] = { fg = c.pink },
    ["@markup.list.checked"] = { fg = c.green },
    ["@markup.list.unchecked"] = { fg = c.fg3 },

    ["@diff.plus"] = { fg = c.green },
    ["@diff.minus"] = { fg = c.red },
    ["@diff.delta"] = { fg = c.yellow },

    ["@tag"] = { fg = c.cyan },
    ["@tag.attribute"] = { fg = c.yellow },
    ["@tag.delimiter"] = { fg = c.pink },

    -- Language-specific
    ["@tag.javascript"] = { fg = c.cyan },
    ["@tag.tsx"] = { fg = c.cyan },
    ["@constructor.lua"] = { fg = c.fg1 },
  }
end

return M
