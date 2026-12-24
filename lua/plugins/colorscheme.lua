-- return {
--   {
--     "folke/tokyonight.nvim",
--     lazy = true,
--     opts = {
--       style = "night",
--       transparent = true, -- Add this line for overall transparency
--       styles = {
--         sidebars = "transparent", -- Optional: make sidebars (like NvimTree, Lazy) transparent
--         floats = "transparent", -- Optional: make floating windows (like LSP info) transparent
--       },
--     },
--   },
--
--   -- Keep your LazyVim colorscheme setting
--   {
--     "LazyVim/LazyVim",
--     opts = {
--       colorscheme = "tokyonight",
--     },
--   },
-- }
return {
  {
    "rose-pine/neovim",
    name = "rose-pine", -- This name must match the colorscheme setting below
    lazy = true,
    opts = {
      -- Use 'main', 'moon', or 'dawn'. 'main' is the default dark.
      -- 'moon' is the high-contrast dark. 'night' from tokyonight
      -- is closest to 'main' or 'moon'.
      variant = "moon",

      -- This is the equivalent of tokyonight's 'transparent = true'
      disable_background = true,

      -- This is the equivalent of 'styles.sidebars = "transparent"'
      disable_sidebar_background = true,

      -- This is the equivalent of 'styles.floats = "transparent"'
      disable_float_background = true,
    },
  },

  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = {
      style = "night",
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
}
