local ink = "#2A1A08"
local gold = "#E8B84A"
local blue = "#7EB6D4"
local brown = "#5C3A1E"
local cream = "#F3E6C8"
local bg = "#241810"
local red = "#E07A5F"
local leaf = "#A3C48A"

local function section(a_fg, a_bg)
  return {
    a = { fg = a_fg, bg = a_bg, gui = "bold" },
    b = { fg = cream, bg = brown },
    c = { fg = cream, bg = bg },
  }
end

return {
  normal = section(ink, gold),
  insert = section(ink, blue),
  visual = section(ink, cream),
  replace = section(ink, red),
  command = section(ink, leaf),
  inactive = {
    a = { fg = cream, bg = bg },
    b = { fg = cream, bg = bg },
    c = { fg = cream, bg = bg },
  },
}
