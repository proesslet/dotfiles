return {
  "folke/tokyonight.nvim",
  lazy = false,    -- Load immediately on startup
  priority = 1000, -- Make sure it loads before other plugins
  config = function()
    require("tokyonight").setup({
      style = "night", -- Options: storm, moon, night, day
      transparent = false,
    })
    vim.cmd([[colorscheme tokyonight]])
  end,
}
