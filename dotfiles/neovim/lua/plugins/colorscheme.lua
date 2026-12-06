local function active_theme()
  local f = io.open(vim.fn.expand("~/.config/icedtea/theme"), "r")
  if not f then
    return "mocha"
  end
  local name = (f:read("*l") or "mocha"):gsub("%s+", "")
  f:close()
  if name == "" then
    return "mocha"
  end
  return name
end

local function apply()
  if active_theme() == "iced-tea" then
    require("icedtea.colors").apply()
  else
    vim.cmd.colorscheme("catppuccin")
  end
end

return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000, -- load before other plugins so highlight groups exist
  opts = {
    flavour = "mocha",
    transparent_background = true,
    integrations = {
      cmp = false,
      blink_cmp = true,
      gitsigns = true,
      telescope = true,
      neotree = true,
      which_key = true,
      aerial = true,
      treesitter = true,
      render_markdown = true,
    },
    styles = {
      conditionals = {}
    }
  },
  config = function(_, opts)
    require("catppuccin").setup(opts)
    apply()
    vim.api.nvim_create_autocmd("FocusGained", {
      group = vim.api.nvim_create_augroup("icedtea_theme", { clear = true }),
      callback = function()
        local want = active_theme() == "iced-tea" and "iced-tea" or "catppuccin"
        if vim.g.colors_name ~= want then
          apply()
        end
      end,
    })
  end,
}
