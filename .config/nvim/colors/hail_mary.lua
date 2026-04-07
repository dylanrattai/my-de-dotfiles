-- =============================================================================
--  Hail Mary — Neovim Colorscheme  (C++ optimized, vivid 4-color)
--  Primary: Blue · Green · Gold · Purple
--  ~/.config/nvim/colors/hail_mary.lua
-- =============================================================================

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
vim.g.colors_name = "hail_mary"
vim.o.background = "dark"
vim.o.termguicolors = true

-- Palette — only colors from the Hail Mary sheet
local c = {
  -- Backgrounds
  void        = "#090c14",
  deep_space  = "#0e1420",
  surface     = "#162035",
  elevated    = "#1e2d47",

  -- Foregrounds
  dim         = "#4d5e7a",
  muted       = "#8a9bbf",
  base        = "#c2cce6",
  bright      = "#e8eeff",

  -- Reds (errors only)
  astrophage  = "#5e0a0a",
  petrova     = "#cc2222",
  flare       = "#ff3535",

  -- Oranges (warnings only)
  solar_deep  = "#8c3000",
  wind        = "#e06000",
  solar_light = "#f59030",
  solar_brt   = "#ffbb44",

  -- Greens
  canopy      = "#0a2818",
  jungle      = "#20a838",
  electric    = "#35d455",

  -- Golds
  rocky       = "#5a3800",
  amber       = "#d08010",
  stellar     = "#ffc820",

  -- Blues
  cosmic      = "#0a2260",
  nebula      = "#1460cc",
  nebula_brt  = "#48a8ff",

  -- Purples
  void_purple = "#280e52",
  aurora      = "#7830cc",
  soft_purple = "#c080ff",

  -- Cyans
  cyan_base   = "#18a8b0",
  cyan_brt    = "#40d8c8",
}

-- Color roles — the 4-color design language:
--   BLUE   → control flow keywords, builtins, info
--   GREEN  → functions, success, active states
--   GOLD   → numbers, constants, operators, parameters
--   PURPLE → types, strings, macros, preprocessor

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- =============================================================================
--  EDITOR UI
-- =============================================================================
hi("Normal",           { fg = c.base,       bg = c.void })
hi("NormalFloat",      { fg = c.base,       bg = c.deep_space })
hi("NormalNC",         { fg = c.muted,      bg = c.void })
hi("FloatBorder",      { fg = c.electric,   bg = c.deep_space })
hi("FloatTitle",       { fg = c.electric,   bg = c.deep_space,   bold = true })

hi("Cursor",           { fg = c.void,       bg = c.electric })
hi("CursorLine",       { bg = c.deep_space })
hi("CursorColumn",     { bg = c.deep_space })
hi("CursorLineNr",     { fg = c.stellar,    bold = true })
hi("ColorColumn",      { bg = c.surface })

hi("LineNr",           { fg = c.dim })
hi("SignColumn",       { bg = c.void })
hi("FoldColumn",       { fg = c.dim,        bg = c.void })
hi("Folded",           { fg = c.muted,      bg = c.surface,      italic = true })

hi("StatusLine",       { fg = c.base,       bg = c.deep_space })
hi("StatusLineNC",     { fg = c.dim,        bg = c.deep_space })
hi("WinSeparator",     { fg = c.elevated })
hi("TabLine",          { fg = c.muted,      bg = c.deep_space })
hi("TabLineFill",      { bg = c.deep_space })
hi("TabLineSel",       { fg = c.electric,   bg = c.surface,      bold = true })

hi("Pmenu",            { fg = c.base,       bg = c.deep_space })
hi("PmenuSel",         { fg = c.void,       bg = c.electric,     bold = true })
hi("PmenuSbar",        { bg = c.surface })
hi("PmenuThumb",       { bg = c.elevated })

hi("Visual",           { bg = c.elevated })
hi("Search",           { fg = c.void,       bg = c.stellar })
hi("CurSearch",        { fg = c.void,       bg = c.electric,     bold = true })
hi("IncSearch",        { fg = c.void,       bg = c.electric })
hi("Substitute",       { fg = c.void,       bg = c.flare })
hi("MatchParen",       { fg = c.stellar,    bg = c.elevated,     bold = true, underline = true })

hi("NonText",          { fg = c.elevated })
hi("EndOfBuffer",      { fg = c.surface })
hi("Directory",        { fg = c.nebula_brt, bold = true })
hi("Title",            { fg = c.electric,   bold = true })
hi("ErrorMsg",         { fg = c.flare,      bold = true })
hi("WarningMsg",       { fg = c.solar_light })
hi("MoreMsg",          { fg = c.electric })
hi("ModeMsg",          { fg = c.electric,   bold = true })
hi("Question",         { fg = c.nebula_brt })

hi("DiffAdd",          { fg = c.electric,   bg = c.canopy })
hi("DiffChange",       { fg = c.amber,      bg = c.rocky })
hi("DiffDelete",       { fg = c.petrova,    bg = c.astrophage })
hi("DiffText",         { fg = c.stellar,    bg = c.solar_deep,   bold = true })
hi("Added",            { fg = c.electric })
hi("Changed",          { fg = c.amber })
hi("Removed",          { fg = c.petrova })

hi("SpellBad",         { undercurl = true,  sp = c.flare })
hi("SpellCap",         { undercurl = true,  sp = c.nebula_brt })
hi("SpellLocal",       { undercurl = true,  sp = c.cyan_brt })
hi("SpellRare",        { undercurl = true,  sp = c.soft_purple })

-- =============================================================================
--  LEGACY SYNTAX  (fallback + filetypes without treesitter)
-- =============================================================================

-- Comments — dim, italicized, clearly secondary
hi("Comment",          { fg = c.dim,        italic = true })
hi("SpecialComment",   { fg = c.muted,      italic = true })

-- PURPLE family — types, strings, preprocessor, macros
hi("Type",             { fg = c.soft_purple })
hi("StorageClass",     { fg = c.soft_purple, bold = true })   -- class, struct, enum
hi("Structure",        { fg = c.soft_purple, bold = true })
hi("Typedef",          { fg = c.soft_purple })
hi("String",           { fg = c.soft_purple })
hi("Character",        { fg = c.aurora })
hi("Boolean",          { fg = c.soft_purple, bold = true })
hi("PreProc",          { fg = c.aurora })                     -- #include, #define
hi("Include",          { fg = c.aurora })
hi("Define",           { fg = c.aurora })
hi("Macro",            { fg = c.aurora,     bold = true })
hi("PreCondit",        { fg = c.aurora })

-- BLUE family — keywords, control flow, builtins
hi("Statement",        { fg = c.nebula_brt })
hi("Keyword",          { fg = c.nebula_brt, bold = true })
hi("Conditional",      { fg = c.nebula_brt, bold = true })    -- if/else/switch
hi("Repeat",           { fg = c.nebula_brt, bold = true })    -- for/while/do
hi("Label",            { fg = c.nebula_brt })                 -- case/default
hi("Exception",        { fg = c.flare,      bold = true })    -- try/catch/throw

-- GREEN family — functions
hi("Function",         { fg = c.electric,   bold = true })
hi("Identifier",       { fg = c.cyan_brt })                   -- variables → cyan accent

-- GOLD family — numbers, constants, operators
hi("Constant",         { fg = c.amber })
hi("Number",           { fg = c.stellar })
hi("Float",            { fg = c.stellar })
hi("Operator",         { fg = c.amber })

-- Specials
hi("Special",          { fg = c.cyan_brt })
hi("SpecialChar",      { fg = c.cyan_brt })
hi("Tag",              { fg = c.electric })
hi("Delimiter",        { fg = c.muted })
hi("Debug",            { fg = c.wind })
hi("Underlined",       { fg = c.nebula_brt, underline = true })
hi("Error",            { fg = c.flare,      bg = c.astrophage })
hi("Todo",             { fg = c.void,       bg = c.stellar,    bold = true })

-- =============================================================================
--  TREESITTER  — C++ optimized assignments
-- =============================================================================

-- Variables
hi("@variable",                 { fg = c.base })              -- plain locals — neutral
hi("@variable.builtin",         { fg = c.nebula_brt,  italic = true })  -- this, self
hi("@variable.parameter",       { fg = c.stellar })           -- GOLD — params stand out
hi("@variable.member",          { fg = c.cyan_brt })          -- CYAN — member vars distinct from locals

-- Constants
hi("@constant",                 { fg = c.amber })             -- GOLD
hi("@constant.builtin",         { fg = c.soft_purple, bold = true })    -- NULL, true, false
hi("@constant.macro",           { fg = c.aurora,     bold = true })     -- #define constants

-- Strings & chars — PURPLE family
hi("@string",                   { fg = c.soft_purple })
hi("@string.escape",            { fg = c.aurora,     bold = true })     -- \n \t etc
hi("@string.special",           { fg = c.aurora })
hi("@string.regexp",            { fg = c.aurora })

-- Numbers — GOLD
hi("@number",                   { fg = c.stellar })
hi("@number.float",             { fg = c.stellar })
hi("@boolean",                  { fg = c.soft_purple, bold = true })

-- Functions — GREEN family
hi("@function",                 { fg = c.electric,   bold = true })     -- definitions
hi("@function.builtin",         { fg = c.jungle,     italic = true })   -- printf etc
hi("@function.macro",           { fg = c.aurora,     bold = true })     -- MACRO() calls
hi("@function.method",          { fg = c.electric })                    -- method defs
hi("@function.method.call",     { fg = c.jungle })                      -- method calls — slightly dimmer
hi("@function.call",            { fg = c.jungle })                      -- function calls

-- Constructor
hi("@constructor",              { fg = c.electric,   bold = true })     -- ClassName()

-- Attributes / annotations
hi("@attribute",                { fg = c.aurora })                      -- [[nodiscard]] etc

-- Keywords — BLUE family
hi("@keyword",                  { fg = c.nebula_brt, bold = true })
hi("@keyword.function",         { fg = c.nebula_brt, bold = true })     -- void, auto (return type context)
hi("@keyword.operator",         { fg = c.nebula_brt })                  -- and, or, not
hi("@keyword.import",           { fg = c.aurora })                      -- #include / import
hi("@keyword.return",           { fg = c.electric,   bold = true })     -- return — GREEN, exits pop
hi("@keyword.exception",        { fg = c.flare,      bold = true })     -- throw, catch, try
hi("@keyword.conditional",      { fg = c.nebula_brt, bold = true })
hi("@keyword.repeat",           { fg = c.nebula_brt, bold = true })
hi("@keyword.directive",        { fg = c.aurora })                      -- #pragma, #ifdef
hi("@keyword.coroutine",        { fg = c.nebula_brt, bold = true })     -- co_await, co_yield

-- Types — PURPLE family
hi("@type",                     { fg = c.soft_purple })                 -- custom types
hi("@type.builtin",             { fg = c.nebula,     bold = true })     -- int/float/void — BLUE (language-owned)
hi("@type.definition",          { fg = c.soft_purple, bold = true })    -- typedef'd names
hi("@type.qualifier",           { fg = c.nebula_brt })                  -- const, volatile, static

-- Namespaces — blue, italic to distinguish from types
hi("@module",                   { fg = c.nebula_brt, italic = true })
hi("@namespace",                { fg = c.nebula_brt, italic = true })

-- Operators & punctuation
hi("@operator",                 { fg = c.amber })                       -- GOLD — +, -, ->, ::
hi("@punctuation.delimiter",    { fg = c.muted })                       -- ; , .
hi("@punctuation.bracket",      { fg = c.muted })                       -- () [] {}
hi("@punctuation.special",      { fg = c.cyan_brt })                    -- ... template <>

-- Comments
hi("@comment",                  { fg = c.dim,        italic = true })
hi("@comment.todo",             { fg = c.void,       bg = c.stellar,    bold = true })
hi("@comment.error",            { fg = c.void,       bg = c.petrova,    bold = true })
hi("@comment.warning",          { fg = c.void,       bg = c.wind,       bold = true })
hi("@comment.note",             { fg = c.void,       bg = c.nebula_brt, bold = true })

-- Markup
hi("@markup.heading.1",         { fg = c.electric,   bold = true })
hi("@markup.heading.2",         { fg = c.nebula_brt, bold = true })
hi("@markup.heading.3",         { fg = c.soft_purple,bold = true })
hi("@markup.heading.4",         { fg = c.stellar,    bold = true })
hi("@markup.raw",               { fg = c.soft_purple,bg = c.deep_space })
hi("@markup.link",              { fg = c.nebula_brt, underline = true })
hi("@markup.link.url",          { fg = c.cyan_brt,   underline = true })
hi("@markup.list",              { fg = c.amber })
hi("@markup.strong",            { fg = c.bright,     bold = true })
hi("@markup.italic",            { fg = c.muted,      italic = true })

-- =============================================================================
--  LSP SEMANTIC TOKENS  — C++ specific
-- =============================================================================
hi("@lsp.type.class",           { fg = c.soft_purple, bold = true })    -- PURPLE
hi("@lsp.type.struct",          { fg = c.soft_purple, bold = true })    -- PURPLE
hi("@lsp.type.enum",            { fg = c.soft_purple })                 -- PURPLE
hi("@lsp.type.enumMember",      { fg = c.amber })                       -- GOLD
hi("@lsp.type.interface",       { fg = c.soft_purple, bold = true })
hi("@lsp.type.namespace",       { fg = c.nebula_brt,  italic = true })  -- BLUE italic
hi("@lsp.type.function",        { fg = c.electric })                    -- GREEN
hi("@lsp.type.method",          { fg = c.electric })                    -- GREEN
hi("@lsp.type.macro",           { fg = c.aurora,     bold = true })     -- deep PURPLE
hi("@lsp.type.type",            { fg = c.soft_purple })                 -- PURPLE
hi("@lsp.type.typeParameter",   { fg = c.soft_purple, italic = true })  -- template T
hi("@lsp.type.parameter",       { fg = c.stellar })                     -- GOLD
hi("@lsp.type.variable",        { fg = c.base })
hi("@lsp.type.property",        { fg = c.cyan_brt })                    -- CYAN members
hi("@lsp.type.keyword",         { fg = c.nebula_brt })                  -- BLUE
hi("@lsp.type.operator",        { fg = c.amber })                       -- GOLD
hi("@lsp.type.number",          { fg = c.stellar })                     -- GOLD
hi("@lsp.type.decorator",       { fg = c.aurora })
hi("@lsp.type.selfParameter",   { fg = c.nebula_brt,  italic = true })
hi("@lsp.type.builtinConstant", { fg = c.soft_purple, bold = true })
hi("@lsp.type.lifetime",        { fg = c.aurora,      italic = true })  -- Rust lifetimes
hi("@lsp.mod.deprecated",       { strikethrough = true })
hi("@lsp.mod.readonly",         { italic = true })
hi("@lsp.mod.static",           { fg = c.nebula_brt,  italic = true })

-- =============================================================================
--  LSP DIAGNOSTICS
-- =============================================================================
hi("DiagnosticError",           { fg = c.flare })
hi("DiagnosticWarn",            { fg = c.solar_light })
hi("DiagnosticInfo",            { fg = c.nebula_brt })
hi("DiagnosticHint",            { fg = c.cyan_brt })
hi("DiagnosticOk",              { fg = c.electric })

hi("DiagnosticUnderlineError",  { undercurl = true, sp = c.flare })
hi("DiagnosticUnderlineWarn",   { undercurl = true, sp = c.solar_light })
hi("DiagnosticUnderlineInfo",   { undercurl = true, sp = c.nebula_brt })
hi("DiagnosticUnderlineHint",   { undercurl = true, sp = c.cyan_brt })

hi("DiagnosticVirtualTextError",{ fg = c.petrova,    bg = c.astrophage, italic = true })
hi("DiagnosticVirtualTextWarn", { fg = c.amber,      bg = c.solar_deep, italic = true })
hi("DiagnosticVirtualTextInfo", { fg = c.nebula_brt, bg = c.cosmic,     italic = true })
hi("DiagnosticVirtualTextHint", { fg = c.cyan_base,  bg = c.deep_space, italic = true })

hi("DiagnosticSignError",       { fg = c.flare })
hi("DiagnosticSignWarn",        { fg = c.solar_light })
hi("DiagnosticSignInfo",        { fg = c.nebula_brt })
hi("DiagnosticSignHint",        { fg = c.cyan_brt })

hi("LspReferenceText",          { bg = c.elevated })
hi("LspReferenceRead",          { bg = c.elevated })
hi("LspReferenceWrite",         { bg = c.elevated,   underline = true })
hi("LspInlayHint",              { fg = c.dim,        bg = c.deep_space,  italic = true })
hi("LspSignatureActiveParameter",{ fg = c.stellar,   bold = true, underline = true })

-- =============================================================================
--  GITSIGNS
-- =============================================================================
hi("GitSignsAdd",               { fg = c.electric })
hi("GitSignsChange",            { fg = c.amber })
hi("GitSignsDelete",            { fg = c.petrova })
hi("GitSignsAddLn",             { bg = c.canopy })
hi("GitSignsChangeLn",          { bg = c.rocky })
hi("GitSignsDeleteLn",          { bg = c.astrophage })

-- =============================================================================
--  TELESCOPE
-- =============================================================================
hi("TelescopeNormal",           { fg = c.base,       bg = c.deep_space })
hi("TelescopeBorder",           { fg = c.nebula_brt, bg = c.deep_space })
hi("TelescopeTitle",            { fg = c.void,       bg = c.nebula_brt,  bold = true })
hi("TelescopePromptBorder",     { fg = c.electric,   bg = c.deep_space })
hi("TelescopePromptTitle",      { fg = c.void,       bg = c.electric,    bold = true })
hi("TelescopePromptPrefix",     { fg = c.electric })
hi("TelescopeResultsBorder",    { fg = c.nebula_brt, bg = c.deep_space })
hi("TelescopePreviewBorder",    { fg = c.soft_purple,bg = c.deep_space })
hi("TelescopePreviewTitle",     { fg = c.void,       bg = c.soft_purple, bold = true })
hi("TelescopeSelection",        { fg = c.bright,     bg = c.elevated,    bold = true })
hi("TelescopeSelectionCaret",   { fg = c.electric })
hi("TelescopeMatching",         { fg = c.stellar,    bold = true })

-- =============================================================================
--  NVIM-CMP
-- =============================================================================
hi("CmpItemAbbr",               { fg = c.base })
hi("CmpItemAbbrDeprecated",     { fg = c.dim,        strikethrough = true })
hi("CmpItemAbbrMatch",          { fg = c.stellar,    bold = true })
hi("CmpItemAbbrMatchFuzzy",     { fg = c.amber,      bold = true })
hi("CmpItemKindFunction",       { fg = c.electric })
hi("CmpItemKindMethod",         { fg = c.electric })
hi("CmpItemKindConstructor",    { fg = c.electric,   bold = true })
hi("CmpItemKindClass",          { fg = c.soft_purple,bold = true })
hi("CmpItemKindStruct",         { fg = c.soft_purple,bold = true })
hi("CmpItemKindInterface",      { fg = c.soft_purple })
hi("CmpItemKindVariable",       { fg = c.base })
hi("CmpItemKindProperty",       { fg = c.cyan_brt })
hi("CmpItemKindField",          { fg = c.cyan_brt })
hi("CmpItemKindEnum",           { fg = c.soft_purple })
hi("CmpItemKindEnumMember",     { fg = c.amber })
hi("CmpItemKindKeyword",        { fg = c.nebula_brt })
hi("CmpItemKindSnippet",        { fg = c.stellar })
hi("CmpItemKindModule",         { fg = c.nebula_brt, italic = true })
hi("CmpItemKindConstant",       { fg = c.amber })
hi("CmpItemKindOperator",       { fg = c.amber })
hi("CmpItemKindTypeParameter",  { fg = c.soft_purple,italic = true })
hi("CmpItemMenu",               { fg = c.dim,        italic = true })

-- =============================================================================
--  WHICH-KEY
-- =============================================================================
hi("WhichKey",                  { fg = c.electric,   bold = true })
hi("WhichKeyGroup",             { fg = c.nebula_brt })
hi("WhichKeyDesc",              { fg = c.base })
hi("WhichKeySeparator",         { fg = c.dim })
hi("WhichKeyFloat",             { bg = c.deep_space })
hi("WhichKeyBorder",            { fg = c.nebula_brt })

-- =============================================================================
--  NEO-TREE
-- =============================================================================
hi("NeoTreeNormal",             { fg = c.base,       bg = c.deep_space })
hi("NeoTreeNormalNC",           { fg = c.muted,      bg = c.deep_space })
hi("NeoTreeDirectoryIcon",      { fg = c.nebula_brt })
hi("NeoTreeDirectoryName",      { fg = c.nebula_brt, bold = true })
hi("NeoTreeFileName",           { fg = c.base })
hi("NeoTreeFileNameOpened",     { fg = c.electric })
hi("NeoTreeGitAdded",           { fg = c.electric })
hi("NeoTreeGitModified",        { fg = c.amber })
hi("NeoTreeGitDeleted",         { fg = c.petrova })
hi("NeoTreeRootName",           { fg = c.electric,   bold = true })

-- =============================================================================
--  INDENT-BLANKLINE
-- =============================================================================
hi("IblIndent",                 { fg = c.surface })
hi("IblScope",                  { fg = c.elevated })

-- =============================================================================
--  TERMINAL COLORS
-- =============================================================================
vim.g.terminal_color_0  = c.deep_space
vim.g.terminal_color_1  = c.petrova
vim.g.terminal_color_2  = c.jungle
vim.g.terminal_color_3  = c.amber
vim.g.terminal_color_4  = c.nebula
vim.g.terminal_color_5  = c.aurora
vim.g.terminal_color_6  = c.cyan_base
vim.g.terminal_color_7  = c.muted
vim.g.terminal_color_8  = c.elevated
vim.g.terminal_color_9  = c.flare
vim.g.terminal_color_10 = c.electric
vim.g.terminal_color_11 = c.stellar
vim.g.terminal_color_12 = c.nebula_brt
vim.g.terminal_color_13 = c.soft_purple
vim.g.terminal_color_14 = c.cyan_brt
vim.g.terminal_color_15 = c.bright
