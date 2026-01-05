# Vesper

An ultra-muted, near-monochromatic colorscheme for Neovim, designed for 20+ hour coding sessions.

## Philosophy

Most colorschemes use 8+ accent colors. Your eyes constantly adjust between them, causing fatigue. Vesper uses **only 3 accent colors**:

- **Teal** `#7a9e8e` - Functions (what you're calling)
- **Sage** `#8a9a70` - Strings (what you're editing)
- **Coral** `#a87a72` - Errors (what needs attention)

Everything else is **monochromatic** - subtle luminance differences guide your eye without color-switching fatigue.

## Features

- **Near-monochromatic** - Only 3 accent colors, everything else grayscale
- **Low contrast (~4:1)** - Optimal for extended viewing, WCAG AA compliant
- **Elevated background** - `#2d2a26` reduces pupil strain vs pure dark
- **Warm undertones** - Brown base, zero blue light in UI
- **Transparent background** - Works with terminal transparency

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "darwin808/vesper.nvim",
  priority = 1000,
  config = function()
    require("vesper").setup({
      transparent = true,
    })
    vim.cmd.colorscheme("vesper")
  end,
}
```

## Configuration

```lua
require("vesper").setup({
  transparent = true,       -- Enable transparent background (default: true)
  dim_inactive = true,      -- Dim inactive windows (default: true)
  terminal_colors = true,   -- Set terminal ANSI colors (default: true)
})
```

## Lualine

```lua
require("lualine").setup({
  options = {
    theme = require("vesper").lualine(),
  },
})
```

## Terminal Themes

Matching terminal themes in `extras/`:

- **Alacritty**: `extras/alacritty/vesper.toml`
- **Kitty**: `extras/kitty/vesper.conf`
- **iTerm2**: `extras/iterm2/vesper.itermcolors`

## The 3-Color System

| Color | Hex       | Usage                    |
|-------|-----------|--------------------------|
| Teal  | `#7a9e8e` | Functions, methods, links |
| Sage  | `#8a9a70` | Strings, git additions    |
| Coral | `#a87a72` | Errors, warnings, deletions |

Everything else uses grayscale from the foreground palette:

| Level | Hex       | Usage                    |
|-------|-----------|--------------------------|
| fg0   | `#b8b0a6` | Brightest (titles only)  |
| fg1   | `#a89f94` | Main text                |
| fg2   | `#918981` | Types, constants         |
| fg3   | `#7a736c` | Operators, punctuation   |
| fg4   | `#635d57` | Comments, line numbers   |

## Why This Works

1. **Reduced eye adjustment** - Your eyes don't switch between 8 different hue receptors
2. **Lower contrast** - `#a89f94` on `#2d2a26` is ~4:1 ratio (vs ~8:1 typical)
3. **Warmer background** - Slightly lighter dark reduces pupil dilation fatigue
4. **Strategic accents** - Color only where it matters: functions you call, strings you edit, errors you fix

## Plugin Support

Full support for: Treesitter, LSP, Snacks, Telescope, Gitsigns, Indent-blankline, Trouble, Flash, Todo-comments, Noice, Bufferline, Lualine, Nvim-tree, Neo-tree, Which-key, Lazy, Mason, Nvim-cmp, Nvim-notify, Mini.nvim

## License

MIT
