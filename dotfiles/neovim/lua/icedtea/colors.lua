local M = {}

local c = {
  fg = "#F3E6C8",
  dim = "#C4B49A",
  muted = "#8A7058",
  gold = "#E8B84A",
  gold_dim = "#C4843C",
  brown = "#A56B3A",
  blue = "#7EB6D4",
  blue_dim = "#6BA3C4",
  ice = "#B4E4E0",
  leaf = "#A3C48A",
  red = "#E07A5F",
  cream = "#F6E7C1",
  bg = "#1A120C",
  bg_alt = "#241810",
  bg_hi = "#3A2818",
  sel = "#2E4554",
  line = "#2C1E14",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

function M.apply()
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  vim.g.colors_name = "iced-tea"

  hi("Normal", { fg = c.fg, bg = "NONE" })
  hi("NormalFloat", { fg = c.fg, bg = c.bg_alt })
  hi("NormalNC", { fg = c.fg, bg = "NONE" })
  hi("FloatBorder", { fg = c.gold_dim, bg = c.bg_alt })
  hi("FloatTitle", { fg = c.gold, bg = c.bg_alt })
  hi("WinSeparator", { fg = c.bg_hi })
  hi("VertSplit", { fg = c.bg_hi })
  hi("SignColumn", { fg = c.muted, bg = "NONE" })
  hi("LineNr", { fg = c.muted })
  hi("CursorLine", { bg = c.line })
  hi("CursorLineNr", { fg = c.gold, bold = true })
  hi("ColorColumn", { bg = c.line })
  hi("Visual", { bg = c.sel })
  hi("Search", { fg = c.bg, bg = c.gold })
  hi("IncSearch", { fg = c.bg, bg = c.blue })
  hi("CurSearch", { fg = c.bg, bg = c.gold })
  hi("MatchParen", { fg = c.gold, bold = true })
  hi("Pmenu", { fg = c.fg, bg = c.bg_alt })
  hi("PmenuSel", { fg = c.bg, bg = c.gold })
  hi("PmenuThumb", { bg = c.gold_dim })
  hi("StatusLine", { fg = c.fg, bg = c.bg_alt })
  hi("StatusLineNC", { fg = c.muted, bg = c.bg_alt })
  hi("TabLine", { fg = c.dim, bg = c.bg_alt })
  hi("TabLineSel", { fg = c.bg, bg = c.gold })
  hi("TabLineFill", { bg = c.bg })
  hi("Title", { fg = c.gold, bold = true })
  hi("Directory", { fg = c.blue })
  hi("NonText", { fg = c.bg_hi })
  hi("Whitespace", { fg = c.bg_hi })
  hi("EndOfBuffer", { fg = c.bg_hi })
  hi("Folded", { fg = c.dim, bg = c.line })
  hi("SpecialKey", { fg = c.muted })

  hi("Comment", { fg = c.muted, italic = true })
  hi("Constant", { fg = c.cream })
  hi("String", { fg = c.leaf })
  hi("Character", { fg = c.leaf })
  hi("Number", { fg = c.ice })
  hi("Boolean", { fg = c.ice })
  hi("Float", { fg = c.ice })
  hi("Identifier", { fg = c.fg })
  hi("Function", { fg = c.blue })
  hi("Statement", { fg = c.gold })
  hi("Conditional", { fg = c.gold })
  hi("Repeat", { fg = c.gold })
  hi("Label", { fg = c.gold_dim })
  hi("Operator", { fg = c.gold_dim })
  hi("Keyword", { fg = c.gold })
  hi("Exception", { fg = c.red })
  hi("PreProc", { fg = c.gold_dim })
  hi("Include", { fg = c.gold })
  hi("Define", { fg = c.gold_dim })
  hi("Macro", { fg = c.gold_dim })
  hi("Type", { fg = c.blue_dim })
  hi("StorageClass", { fg = c.gold })
  hi("Structure", { fg = c.blue_dim })
  hi("Typedef", { fg = c.blue_dim })
  hi("Special", { fg = c.cream })
  hi("SpecialChar", { fg = c.cream })
  hi("Tag", { fg = c.blue })
  hi("Delimiter", { fg = c.dim })
  hi("SpecialComment", { fg = c.muted })
  hi("Todo", { fg = c.bg, bg = c.gold, bold = true })
  hi("Error", { fg = c.red })
  hi("Underlined", { fg = c.blue, underline = true })

  hi("DiagnosticError", { fg = c.red })
  hi("DiagnosticWarn", { fg = c.gold })
  hi("DiagnosticInfo", { fg = c.blue })
  hi("DiagnosticHint", { fg = c.ice })
  hi("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
  hi("DiagnosticUnderlineWarn", { sp = c.gold, undercurl = true })
  hi("DiagnosticUnderlineInfo", { sp = c.blue, undercurl = true })
  hi("DiagnosticUnderlineHint", { sp = c.ice, undercurl = true })

  hi("DiffAdd", { fg = c.leaf })
  hi("DiffChange", { fg = c.gold })
  hi("DiffDelete", { fg = c.red })
  hi("GitSignsAdd", { fg = c.leaf })
  hi("GitSignsChange", { fg = c.gold })
  hi("GitSignsDelete", { fg = c.red })

  hi("TelescopeNormal", { fg = c.fg, bg = c.bg_alt })
  hi("TelescopeBorder", { fg = c.gold_dim, bg = c.bg_alt })
  hi("TelescopeTitle", { fg = c.gold, bold = true })
  hi("TelescopeSelection", { fg = c.fg, bg = c.bg_hi })
  hi("TelescopeMatching", { fg = c.gold, bold = true })
  hi("TelescopePromptPrefix", { fg = c.gold })

  hi("NeoTreeNormal", { fg = c.fg, bg = "NONE" })
  hi("NeoTreeDirectoryName", { fg = c.blue })
  hi("NeoTreeDirectoryIcon", { fg = c.gold })
  hi("NeoTreeFileName", { fg = c.fg })
  hi("NeoTreeGitModified", { fg = c.gold })
  hi("NeoTreeGitAdded", { fg = c.leaf })
  hi("NeoTreeGitDeleted", { fg = c.red })
  hi("NeoTreeRootName", { fg = c.gold, bold = true })

  hi("@variable", { fg = c.fg })
  hi("@variable.builtin", { fg = c.gold_dim })
  hi("@string", { fg = c.leaf })
  hi("@number", { fg = c.ice })
  hi("@boolean", { fg = c.ice })
  hi("@constant", { fg = c.cream })
  hi("@function", { fg = c.blue })
  hi("@function.builtin", { fg = c.blue })
  hi("@keyword", { fg = c.gold })
  hi("@keyword.function", { fg = c.gold })
  hi("@operator", { fg = c.gold_dim })
  hi("@type", { fg = c.blue_dim })
  hi("@comment", { fg = c.muted, italic = true })
  hi("@punctuation", { fg = c.dim })
  hi("@markup.heading", { fg = c.gold, bold = true })
  hi("@markup.link", { fg = c.blue })

  -- highlight clear wipes plugin groups. Let them repaint after this theme applies.
  if not vim.g.icedtea_applying_colors then
    vim.g.icedtea_applying_colors = true
    vim.api.nvim_exec_autocmds("ColorScheme", { pattern = "iced-tea" })
    vim.g.icedtea_applying_colors = false
  end
end

return M
