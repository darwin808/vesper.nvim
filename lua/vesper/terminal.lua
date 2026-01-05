-- Vesper terminal colors

local M = {}

function M.setup(c)
  -- Terminal ANSI colors
  vim.g.terminal_color_0 = c.bg0      -- black
  vim.g.terminal_color_1 = c.red      -- red
  vim.g.terminal_color_2 = c.green    -- green
  vim.g.terminal_color_3 = c.yellow   -- yellow
  vim.g.terminal_color_4 = c.blue     -- blue
  vim.g.terminal_color_5 = c.purple   -- magenta
  vim.g.terminal_color_6 = c.cyan     -- cyan
  vim.g.terminal_color_7 = c.fg1      -- white

  vim.g.terminal_color_8 = c.fg4          -- bright black
  vim.g.terminal_color_9 = c.bright_red   -- bright red
  vim.g.terminal_color_10 = c.bright_green  -- bright green
  vim.g.terminal_color_11 = c.bright_yellow -- bright yellow
  vim.g.terminal_color_12 = c.bright_blue   -- bright blue
  vim.g.terminal_color_13 = c.bright_purple -- bright magenta
  vim.g.terminal_color_14 = c.bright_cyan   -- bright cyan
  vim.g.terminal_color_15 = c.fg0           -- bright white
end

return M
