# suedez.nvim

A minimal Neovim colorscheme in warm, muted tones inspired by suede.

## Install

Install with your favorite plugin manager.

```lua
-- lazy.nvim
{
  'deepzS2/suedez.nvim',
  dependencies = {
    -- 'nvim-mini/mini.nvim'
    -- or
    -- 'nvim-mini/mini.hues'
  },
}

-- vim.pack
vim.pack.add({
    'https://github.com/deepzS2/suedez.nvim',
    -- 'https://github.com/nvim-mini/mini.nvim',
    -- or
    -- 'https://github.com/nvim-mini/mini.hues',
})
```

### Nix

As a flake input:

```nix
# flake.nix
inputs.suedez = {
  url = "github:deepzS2/suedez.nvim";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

## Usage

First, you'll need to call `setup()` with some options:

```lua
require('suedez').setup({
  italic_comments = true,  -- italic comments
  transparent = false,     -- transparent background
  plugins = { default = true }, -- plugin integrations
})
```

Then you can simply write:

```lua
vim.cmd.colorscheme 'suedez'
```

After changing options, run `:colorscheme suedez` again.

## Inspirations

- **gruvbox**: warm, muted retro tones and generous contrast between background and accents.
- **kanagawa.nvim**: soft palette structure and careful semantic color mapping.
- **mini.hues**: the theme's base — highlights derive from one background, one text and one accent color (`#c6a48c`).

## Screenshots

![Dashboard](assets/theme.png)
