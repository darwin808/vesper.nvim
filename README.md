# Vesper

A warm, eye-friendly colorscheme for Neovim, optimized for all-day terminal use with reduced blue light.

## Features

- **Warm color palette** - Brown/amber undertones instead of harsh grays
- **Reduced blue light** - Teal replaces blue where possible, minimizing eye strain
- **Soft contrast** - ~5:1 contrast ratio (WCAG AA) for comfortable extended viewing
- **Desaturated accents** - 20-30% less saturated than typical themes
- **Transparent background** - Works beautifully with terminal transparency
- **Comprehensive support** - Treesitter, LSP, and 20+ popular plugins

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "yourusername/vesper.nvim",
  priority = 1000,
  config = function()
    require("vesper").setup({
      transparent = true,
    })
    vim.cmd.colorscheme("vesper")
  end,
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "yourusername/vesper.nvim",
  config = function()
    require("vesper").setup()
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
  styles = {
    comments = {},          -- No italic/bold (clean, uniform look)
    keywords = {},
  },
})
```

## Lualine

Vesper includes a matching lualine theme:

```lua
require("lualine").setup({
  options = {
    theme = require("vesper").lualine(),
  },
})
```

## Terminal Themes

Matching terminal themes are available in the `extras/` directory:

- **Alacritty**: `extras/alacritty/vesper.toml`
- **Kitty**: `extras/kitty/vesper.conf`
- **iTerm2**: `extras/iterm2/vesper.itermcolors`

### Alacritty

Add to your `alacritty.toml`:

```toml
import = ["~/.config/alacritty/vesper.toml"]
```

### Kitty

Add to your `kitty.conf`:

```
include vesper.conf
```

### iTerm2

1. Open iTerm2 Preferences
2. Go to Profiles > Colors
3. Click "Color Presets..." dropdown
4. Select "Import..."
5. Choose `vesper.itermcolors`

## Palette

| Color   | Hex       | Usage                           |
|---------|-----------|----------------------------------|
| bg0     | `#1a1816` | Deepest background              |
| bg1     | `#24211e` | Main editor background          |
| bg2     | `#2e2a27` | Selection, visual               |
| bg3     | `#3a3530` | UI elements, line numbers       |
| fg1     | `#d4c8b6` | Main text                       |
| fg0     | `#e5d9c7` | Brightest text                  |
| red     | `#c47067` | Errors, deletions               |
| orange  | `#c98f5f` | Warnings, constants             |
| yellow  | `#b8a560` | Types, classes                  |
| green   | `#7fa65c` | Strings, additions              |
| cyan    | `#6ba89a` | Functions (replaces blue)       |
| blue    | `#7d9bab` | Keywords (very muted)           |
| purple  | `#a689a8` | Special                         |
| pink    | `#b8878f` | Punctuation, operators          |

## Comparison with Gruvbox

| Element    | Gruvbox     | Vesper      | Improvement              |
|------------|-------------|-------------|--------------------------|
| Background | `#282828`   | `#24211e`   | Warmer, less harsh       |
| Foreground | `#ebdbb2`   | `#d4c8b6`   | Less contrast strain     |
| Blue       | `#83a598`   | `#6ba89a`   | Less blue light (teal)   |
| Yellow     | `#fabd2f`   | `#b8a560`   | No "color burn"          |
| Red        | `#fb4934`   | `#c47067`   | Softer error viewing     |

## Plugin Support

- [Treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [LSP Diagnostics](https://neovim.io/doc/user/lsp.html)
- [Snacks.nvim](https://github.com/folke/snacks.nvim)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [Gitsigns](https://github.com/lewis6991/gitsigns.nvim)
- [Indent-blankline](https://github.com/lukas-reineke/indent-blankline.nvim)
- [Trouble](https://github.com/folke/trouble.nvim)
- [Flash](https://github.com/folke/flash.nvim)
- [Todo-comments](https://github.com/folke/todo-comments.nvim)
- [Noice](https://github.com/folke/noice.nvim)
- [Bufferline](https://github.com/akinsho/bufferline.nvim)
- [Lualine](https://github.com/nvim-lualine/lualine.nvim)
- [Nvim-tree](https://github.com/nvim-tree/nvim-tree.lua)
- [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim)
- [Which-key](https://github.com/folke/which-key.nvim)
- [Lazy](https://github.com/folke/lazy.nvim)
- [Mason](https://github.com/williamboman/mason.nvim)
- [Nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
- [Nvim-notify](https://github.com/rcarriga/nvim-notify)
- [Mini.nvim](https://github.com/echasnovski/mini.nvim)

## License

MIT
