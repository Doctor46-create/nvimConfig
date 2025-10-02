-- lua/plugins/colors.lua
return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false, -- Ensure it's loaded during startup
    priority = 1000, -- Load before other plugins
    config = function()
      require("kanagawa").setup({
        -- Your configuration options here
        compile = false,
        undercurl = true,
        commentStyle = { italic = true },
        functionStyle = {},
        keywordStyle = { italic = true },
        statementStyle = { bold = true },
        typeStyle = {},
        transparent = true,
        dimInactive = false,
        terminalColors = true,
        colors = { -- add/modify theme and palette colors
          palette = {},
          theme = {
            wave = {},
            lotus = {},
            dragon = {},
            all = {},
          },
        },
      })
      vim.cmd("colorscheme kanagawa") -- or set it as default in init.lua
    end,
  },
}
