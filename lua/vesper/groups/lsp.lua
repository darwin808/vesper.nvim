-- Vesper LSP and diagnostic highlights
-- Ultra-muted for marathon coding - errors visible but not screaming

local M = {}

function M.get(c, opts)
  return {
    -- Diagnostics (muted - only errors/warnings use accent)
    DiagnosticError = { fg = c.accent3 },
    DiagnosticWarn = { fg = c.accent3 },
    DiagnosticInfo = { fg = c.fg3 },
    DiagnosticHint = { fg = c.fg4 },
    DiagnosticOk = { fg = c.accent2 },

    -- Virtual text (very subtle background)
    DiagnosticVirtualTextError = { fg = c.accent3, bg = c.bg2 },
    DiagnosticVirtualTextWarn = { fg = c.accent3, bg = c.bg2 },
    DiagnosticVirtualTextInfo = { fg = c.fg3, bg = c.bg2 },
    DiagnosticVirtualTextHint = { fg = c.fg4, bg = c.bg2 },
    DiagnosticVirtualTextOk = { fg = c.accent2, bg = c.bg2 },

    -- Underlines (subtle)
    DiagnosticUnderlineError = { sp = c.accent3, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.accent3, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.fg3, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.fg4, undercurl = true },
    DiagnosticUnderlineOk = { sp = c.accent2, undercurl = true },

    DiagnosticFloatingError = { fg = c.accent3 },
    DiagnosticFloatingWarn = { fg = c.accent3 },
    DiagnosticFloatingInfo = { fg = c.fg3 },
    DiagnosticFloatingHint = { fg = c.fg4 },
    DiagnosticFloatingOk = { fg = c.accent2 },

    DiagnosticSignError = { fg = c.accent3 },
    DiagnosticSignWarn = { fg = c.accent3 },
    DiagnosticSignInfo = { fg = c.fg3 },
    DiagnosticSignHint = { fg = c.fg4 },
    DiagnosticSignOk = { fg = c.accent2 },

    -- LSP References (subtle)
    LspReferenceText = { bg = c.bg3 },
    LspReferenceRead = { bg = c.bg3 },
    LspReferenceWrite = { bg = c.bg3 },

    -- LSP Document Highlights
    LspSignatureActiveParameter = { fg = c.fg0, bold = true },

    -- LSP Code Lens (very muted)
    LspCodeLens = { fg = c.fg4 },
    LspCodeLensSeparator = { fg = c.fg4 },

    -- LSP Inlay Hints (very muted)
    LspInlayHint = { fg = c.fg4, bg = c.bg2 },

    -- Semantic Tokens (near-monochrome)
    ["@lsp.type.class"] = { fg = c.fg2 },
    ["@lsp.type.decorator"] = { fg = c.fg2 },
    ["@lsp.type.enum"] = { fg = c.fg2 },
    ["@lsp.type.enumMember"] = { fg = c.fg2 },
    ["@lsp.type.function"] = { fg = c.accent1 },      -- ACCENT
    ["@lsp.type.interface"] = { fg = c.fg2 },
    ["@lsp.type.macro"] = { fg = c.fg2 },
    ["@lsp.type.method"] = { fg = c.accent1 },        -- ACCENT
    ["@lsp.type.namespace"] = { fg = c.fg1 },
    ["@lsp.type.parameter"] = { fg = c.fg1 },
    ["@lsp.type.property"] = { fg = c.fg1 },
    ["@lsp.type.struct"] = { fg = c.fg2 },
    ["@lsp.type.type"] = { fg = c.fg2 },
    ["@lsp.type.typeParameter"] = { fg = c.fg2 },
    ["@lsp.type.variable"] = { fg = c.fg1 },

    ["@lsp.mod.deprecated"] = { strikethrough = true },
    ["@lsp.mod.readonly"] = { fg = c.fg2 },
    ["@lsp.mod.defaultLibrary"] = { fg = c.fg2 },

    ["@lsp.typemod.function.defaultLibrary"] = { fg = c.accent1 },
    ["@lsp.typemod.variable.defaultLibrary"] = { fg = c.fg2 },
    ["@lsp.typemod.variable.readonly"] = { fg = c.fg2 },
  }
end

return M
