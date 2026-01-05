-- Vesper - A warm, eye-friendly colorscheme for Neovim
-- Optimized for all-day terminal use with reduced blue light

local M = {}

M.config = {
  transparent = true,
  dim_inactive = true,
  terminal_colors = true,
  styles = {
    comments = {},
    keywords = {},
  },
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

local function set_highlights(groups)
  for group, settings in pairs(groups) do
    vim.api.nvim_set_hl(0, group, settings)
  end
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "vesper"

  local palette = require("vesper.palette")
  local c = palette.colors
  local opts = M.config

  -- Load highlight groups
  local base = require("vesper.groups.base")
  local syntax = require("vesper.groups.syntax")
  local lsp = require("vesper.groups.lsp")
  local plugins = require("vesper.groups.plugins")

  set_highlights(base.get(c, opts))
  set_highlights(syntax.get(c, opts))
  set_highlights(lsp.get(c, opts))
  set_highlights(plugins.get(c, opts))

  -- Terminal colors
  if opts.terminal_colors then
    local terminal = require("vesper.terminal")
    terminal.setup(c)
  end
end

-- Lualine theme
function M.lualine()
  local palette = require("vesper.palette")
  local c = palette.colors

  return {
    normal = {
      a = { fg = c.bg1, bg = c.cyan, gui = "bold" },
      b = { fg = c.fg1, bg = c.bg3 },
      c = { fg = c.fg2, bg = c.bg0 },
    },
    insert = {
      a = { fg = c.bg1, bg = c.green, gui = "bold" },
      b = { fg = c.fg1, bg = c.bg3 },
      c = { fg = c.fg2, bg = c.bg0 },
    },
    visual = {
      a = { fg = c.bg1, bg = c.yellow, gui = "bold" },
      b = { fg = c.fg1, bg = c.bg3 },
      c = { fg = c.fg2, bg = c.bg0 },
    },
    replace = {
      a = { fg = c.bg1, bg = c.red, gui = "bold" },
      b = { fg = c.fg1, bg = c.bg3 },
      c = { fg = c.fg2, bg = c.bg0 },
    },
    command = {
      a = { fg = c.bg1, bg = c.orange, gui = "bold" },
      b = { fg = c.fg1, bg = c.bg3 },
      c = { fg = c.fg2, bg = c.bg0 },
    },
    inactive = {
      a = { fg = c.fg3, bg = c.bg0 },
      b = { fg = c.fg4, bg = c.bg0 },
      c = { fg = c.fg4, bg = c.bg0 },
    },
  }
end

return M
