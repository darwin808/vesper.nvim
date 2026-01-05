-- Vesper LSP and diagnostic highlights

local M = {}

function M.get(c, opts)
  return {
    -- Diagnostics
    DiagnosticError = { fg = c.error },
    DiagnosticWarn = { fg = c.warn },
    DiagnosticInfo = { fg = c.info },
    DiagnosticHint = { fg = c.hint },
    DiagnosticOk = { fg = c.green },

    DiagnosticVirtualTextError = { fg = c.error, bg = c.bg2 },
    DiagnosticVirtualTextWarn = { fg = c.warn, bg = c.bg2 },
    DiagnosticVirtualTextInfo = { fg = c.info, bg = c.bg2 },
    DiagnosticVirtualTextHint = { fg = c.hint, bg = c.bg2 },
    DiagnosticVirtualTextOk = { fg = c.green, bg = c.bg2 },

    DiagnosticUnderlineError = { sp = c.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.warn, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.info, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.hint, undercurl = true },
    DiagnosticUnderlineOk = { sp = c.green, undercurl = true },

    DiagnosticFloatingError = { fg = c.error },
    DiagnosticFloatingWarn = { fg = c.warn },
    DiagnosticFloatingInfo = { fg = c.info },
    DiagnosticFloatingHint = { fg = c.hint },
    DiagnosticFloatingOk = { fg = c.green },

    DiagnosticSignError = { fg = c.error },
    DiagnosticSignWarn = { fg = c.warn },
    DiagnosticSignInfo = { fg = c.info },
    DiagnosticSignHint = { fg = c.hint },
    DiagnosticSignOk = { fg = c.green },

    -- LSP References
    LspReferenceText = { bg = c.bg3 },
    LspReferenceRead = { bg = c.bg3 },
    LspReferenceWrite = { bg = c.bg3 },

    -- LSP Document Highlights
    LspSignatureActiveParameter = { fg = c.orange, bold = true },

    -- LSP Code Lens
    LspCodeLens = { fg = c.fg4 },
    LspCodeLensSeparator = { fg = c.fg4 },

    -- LSP Inlay Hints
    LspInlayHint = { fg = c.fg4, bg = c.bg2 },

    -- Semantic Tokens
    ["@lsp.type.class"] = { fg = c.yellow },
    ["@lsp.type.decorator"] = { fg = c.purple },
    ["@lsp.type.enum"] = { fg = c.yellow },
    ["@lsp.type.enumMember"] = { fg = c.orange },
    ["@lsp.type.function"] = { fg = c.cyan },
    ["@lsp.type.interface"] = { fg = c.yellow },
    ["@lsp.type.macro"] = { fg = c.purple },
    ["@lsp.type.method"] = { fg = c.cyan },
    ["@lsp.type.namespace"] = { fg = c.fg1 },
    ["@lsp.type.parameter"] = { fg = c.fg2 },
    ["@lsp.type.property"] = { fg = c.fg1 },
    ["@lsp.type.struct"] = { fg = c.yellow },
    ["@lsp.type.type"] = { fg = c.yellow },
    ["@lsp.type.typeParameter"] = { fg = c.yellow },
    ["@lsp.type.variable"] = { fg = c.fg1 },

    ["@lsp.mod.deprecated"] = { strikethrough = true },
    ["@lsp.mod.readonly"] = { fg = c.orange },
    ["@lsp.mod.defaultLibrary"] = { fg = c.orange },

    ["@lsp.typemod.function.defaultLibrary"] = { fg = c.cyan },
    ["@lsp.typemod.variable.defaultLibrary"] = { fg = c.orange },
    ["@lsp.typemod.variable.readonly"] = { fg = c.orange },
  }
end

return M
