return {
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      local name = "mocha"
      local f = io.open(vim.fn.expand("~/.config/icedtea/theme"), "r")
      if f then
        name = (f:read("*l") or "mocha"):gsub("%s+", "")
        f:close()
      end
      local theme = name == "iced-tea" and "iced-tea" or "catppuccin-mocha"
      return {
        options = { theme = theme },
      }
    end,
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {},
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "Find" },
        { "<leader>g", group = "Git" },
        { "<leader>h", group = "Hunk" },
        { "<leader>c", group = "Code" },
        { "<leader>r", group = "Rename" },
      },
    },
  },
}
