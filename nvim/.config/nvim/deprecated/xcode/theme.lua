-- ~/.config/nvim/lua/xcode/theme.lua

local M = {}

local function hl(group, spec)
  local clean = {}
  for k, v in pairs(spec) do
    if v ~= nil then
      clean[k] = v
    end
  end
  vim.api.nvim_set_hl(0, group, clean)
end

local function link(from, to)
  hl(from, { link = to })
end

function M.setup(p)
  -- Base UI
  hl("Normal", { fg = p.normal_text, bg = p.editor_bg })
  hl("NormalFloat", { fg = p.normal_text, bg = p.window_bg })
  hl("FloatBorder", { fg = p.border, bg = p.window_bg })

  hl("LineNr", { fg = p.muted_text, bg = p.editor_bg })
  hl("CursorLineNr", { fg = p.normal_text, bg = p.current_line })
  hl("EndOfBuffer", { fg = p.editor_bg, bg = p.editor_bg})
  hl("CursorLine", { bg = p.current_line })
  hl("SignColumn", { bg = p.editor_bg })

  hl("VertSplit", { fg = p.editor_pane_split, bg = p.editor_bg })
  hl("WinSeparator", { fg = p.editor_pane_split, bg = p.editor_bg })
  vim.opt.fillchars:append({ vert = "┃" })

  hl("StatusLine", { fg = p.accent_text, bg = p.window_bg_2 })
  hl("StatusLineNC", { fg = p.muted_text, bg = p.window_bg })

  hl("Visual", { bg = p.selection })
  -- UI colors
  local bg = p.editor_bg
  local bg2 = p.window_bg
  local fg = p.cursor
  local muted = p.muted_text

  -- Semantic colors
  local plain_text = p.plain_text
  local comments = p.comments
  local documentation_markup = p.documentation_markup
  local documentation_markup_keywords = p.documentation_markup_keywords
  local marks = p.marks

  local strings = p.strings
  local characters = p.characters
  local numbers = p.numbers

  local regex_literals = p.regex_literals
  local regex_literal_numbers = p.regex_literal_numbers
  local regex_literal_capture_names = p.regex_literal_capture_names
  local regex_literal_character_class_names = p.regex_literal_character_class_names
  local regex_literal_operators = p.regex_literal_operators

  local keywords = p.keywords
  local preprocessor_statements = p.preprocessor_statements
  local urls = p.urls
  local attributes = p.attributes
  local type_declarations = p.type_declarations
  local other_declarations = p.other_declarations

  local project_class_names = p.project_class_names
  local project_function_and_method_names = p.project_function_and_method_names
  local project_constants = p.project_constants
  local project_type_names = p.project_type_names
  local project_properties_and_globals = p.project_properties_and_globals
  local project_preprocessor_macros = p.project_preprocessor_macros

  local other_class_names = p.other_class_names
  local other_function_and_method_names = p.other_function_and_method_names
  local other_constants = p.other_constants
  local other_type_names = p.other_type_names
  local other_properties_and_globals = p.other_properties_and_globals
  local other_preprocessor_macros = p.other_preprocessor_macros

  local heading = p.heading

  hl("Search", { fg = bg, bg = heading, bold = true })
  hl("IncSearch", { fg = bg, bg = marks, bold = true })
  hl("MatchParen", { fg = heading, bold = true })

  hl("Folded", { fg = muted, bg = bg2, italic = true })
  hl("Pmenu", { fg = fg, bg = bg2 })
  hl("PmenuSel", { fg = bg, bg = heading, bold = true })
  hl("PmenuSbar", { bg = bg2 })
  hl("PmenuThumb", { bg = muted })

  -- Xcode semantic groups
  hl("XcodePlainText", { fg = plain_text })
  hl("XcodeComments", { fg = comments, italic = true })
  hl("XcodeDocumentationMarkup", { fg = documentation_markup, italic = true })
  hl("XcodeDocumentationMarkupKeywords", { fg = documentation_markup_keywords, bold = true })
  hl("XcodeMarks", { fg = marks, bold = true })

  hl("XcodeStrings", { fg = strings })
  hl("XcodeCharacters", { fg = characters })
  hl("XcodeNumbers", { fg = numbers })

  hl("XcodeRegexLiterals", { fg = regex_literals })
  hl("XcodeRegexLiteralNumbers", { fg = regex_literal_numbers })
  hl("XcodeRegexLiteralCaptureNames", { fg = regex_literal_capture_names })
  hl("XcodeRegexLiteralCharacterClassNames", { fg = regex_literal_character_class_names })
  hl("XcodeRegexLiteralOperators", { fg = regex_literal_operators })

  hl("XcodeKeywords", { fg = keywords, bold = true })
  hl("XcodePreprocessorStatements", { fg = preprocessor_statements })
  hl("XcodeURLs", { fg = urls, underline = true })
  hl("XcodeAttributes", { fg = attributes })
  hl("XcodeTypeDeclarations", { fg = type_declarations })
  hl("XcodeOtherDeclarations", { fg = other_declarations })

  hl("XcodeProjectClassNames", { fg = project_class_names })
  hl("XcodeProjectFunctionAndMethodNames", { fg = project_function_and_method_names })
  hl("XcodeProjectConstants", { fg = project_constants })
  hl("XcodeProjectTypeNames", { fg = project_type_names })
  hl("XcodeProjectPropertiesAndGlobals", { fg = project_properties_and_globals })
  hl("XcodeProjectPreprocessorMacros", { fg = project_preprocessor_macros })

  hl("XcodeOtherClassNames", { fg = other_class_names })
  hl("XcodeOtherFunctionAndMethodNames", { fg = other_function_and_method_names })
  hl("XcodeOtherConstants", { fg = other_constants })
  hl("XcodeOtherTypeNames", { fg = other_type_names })
  hl("XcodeOtherPropertiesAndGlobals", { fg = other_properties_and_globals })
  hl("XcodeOtherPreprocessorMacros", { fg = other_preprocessor_macros })

  hl("XcodeHeading", { fg = heading, bold = true })

  -- Vim syntax groups
  link("Comment", "XcodeComments")
  link("SpecialComment", "XcodeDocumentationMarkup")

  link("String", "XcodeStrings")
  link("Character", "XcodeCharacters")
  link("Number", "XcodeNumbers")
  link("Float", "XcodeNumbers")
  link("Boolean", "XcodeNumbers")

  hl("Identifier", { fg = plain_text })
  link("Function", "XcodeProjectFunctionAndMethodNames")

  link("Keyword", "XcodeKeywords")
  link("Conditional", "XcodeKeywords")
  link("Repeat", "XcodeKeywords")
  link("Exception", "XcodeKeywords")
  link("Label", "XcodeKeywords")

  hl("Operator", { fg = plain_text })
  hl("Delimiter", { fg = plain_text })

  link("Type", "XcodeTypeDeclarations")
  link("StorageClass", "XcodeOtherDeclarations")
  link("Structure", "XcodeProjectClassNames")
  link("Typedef", "XcodeTypeDeclarations")

  link("Constant", "XcodeProjectConstants")
  link("PreProc", "XcodePreprocessorStatements")
  link("Include", "XcodePreprocessorStatements")
  link("Define", "XcodeProjectPreprocessorMacros")
  link("Macro", "XcodeProjectPreprocessorMacros")
  link("PreCondit", "XcodePreprocessorStatements")

  link("Tag", "XcodeAttributes")
  link("Underlined", "XcodeURLs")
  link("Title", "XcodeHeading")
  link("Special", "XcodeAttributes")
  link("SpecialChar", "XcodeCharacters")

  -- Treesitter
  link("@comment", "Comment")
  link("@comment.documentation", "XcodeDocumentationMarkup")
  link("@markup.heading", "XcodeHeading")
  link("@markup.raw", "XcodeDocumentationMarkup")
  link("@markup.link.url", "XcodeURLs")
  link("@markup.link.label", "XcodeDocumentationMarkupKeywords")

  link("@string", "String")
  link("@string.documentation", "XcodeDocumentationMarkup")
  link("@string.regex", "XcodeRegexLiterals")
  link("@character", "Character")

  link("@number", "Number")
  link("@number.float", "Float")
  link("@boolean", "Boolean")

  link("@keyword", "Keyword")
  link("@keyword.function", "Keyword")
  link("@keyword.return", "Keyword")
  link("@keyword.operator", "Operator")
  link("@keyword.import", "PreProc")
  link("@keyword.directive", "PreProc")

  link("@type", "XcodeProjectTypeNames")
  link("@type.definition", "XcodeTypeDeclarations")
  link("@type.builtin", "XcodeOtherTypeNames")
  link("@attribute", "XcodeAttributes")

  hl("@variable", { fg = plain_text })
  link("@variable.builtin", "XcodeOtherPropertiesAndGlobals")
  link("@variable.member", "XcodeProjectPropertiesAndGlobals")
  link("@property", "XcodeProjectPropertiesAndGlobals")

  link("@constant", "XcodeProjectConstants")
  link("@constant.builtin", "XcodeOtherConstants")
  link("@constant.macro", "XcodeProjectPreprocessorMacros")

  link("@function", "XcodeProjectFunctionAndMethodNames")
  link("@function.method", "XcodeProjectFunctionAndMethodNames")
  link("@function.builtin", "XcodeOtherFunctionAndMethodNames")
  link("@constructor", "XcodeProjectClassNames")
  link("@module", "XcodeProjectClassNames")

  link("@tag", "XcodeKeywords")
  link("@tag.delimiter", "XcodeKeywords")
  link("@tag.attribute", "XcodeAttributes")

  -- LSP semantic tokens
  link("@lsp.type.class", "XcodeProjectClassNames")
  link("@lsp.type.decorator", "XcodeAttributes")
  link("@lsp.type.enum", "XcodeProjectTypeNames")
  link("@lsp.type.enumMember", "XcodeProjectConstants")
  link("@lsp.type.function", "XcodeProjectFunctionAndMethodNames")
  link("@lsp.type.interface", "XcodeProjectTypeNames")
  link("@lsp.type.macro", "XcodeProjectPreprocessorMacros")
  link("@lsp.type.method", "XcodeProjectFunctionAndMethodNames")
  link("@lsp.type.namespace", "XcodeProjectClassNames")
  link("@lsp.type.parameter", "XcodePlainText")
  link("@lsp.type.property", "XcodeProjectPropertiesAndGlobals")
  link("@lsp.type.type", "XcodeProjectTypeNames")
  link("@lsp.type.typeParameter", "XcodeTypeDeclarations")
  link("@lsp.type.variable", "XcodePlainText")

  -- Diagnostics
  hl("DiagnosticError", { fg = marks })
  hl("DiagnosticWarn", { fg = numbers })
  hl("DiagnosticInfo", { fg = other_function_and_method_names })
  hl("DiagnosticHint", { fg = muted })

  hl("DiagnosticVirtualTextError", { fg = marks, bg = bg2 })
  hl("DiagnosticVirtualTextWarn", { fg = numbers, bg = bg2 })
  hl("DiagnosticVirtualTextInfo", { fg = other_function_and_method_names, bg = bg2 })
  hl("DiagnosticVirtualTextHint", { fg = muted, bg = bg2 })

  hl("DiagnosticUnderlineError", { undercurl = true, sp = marks })
  hl("DiagnosticUnderlineWarn", { undercurl = true, sp = numbers })
  hl("DiagnosticUnderlineInfo", { undercurl = true, sp = other_function_and_method_names })
  hl("DiagnosticUnderlineHint", { undercurl = true, sp = muted })

  hl("LspReferenceText", { bg = bg2 })
  hl("LspReferenceRead", { bg = bg2 })
  hl("LspReferenceWrite", { bg = bg2 })
  hl("LspInlayHint", { fg = muted, bg = bg2, italic = true })

  -- Plugins
  hl("TelescopeNormal", { fg = fg, bg = p.window_bg })
  hl("TelescopeBorder", { fg = p.border, bg = p.window_bg })
  hl("TelescopePromptNormal", { fg = fg, bg = bg2 })
  hl("TelescopePromptBorder", { fg = muted, bg = bg2 })
  hl("TelescopeSelection", { bg = bg2, bold = true })

  hl("GitSignsAdd", { fg = strings })
  hl("GitSignsChange", { fg = numbers })
  hl("GitSignsDelete", { fg = marks })
  
  hl("NeoTreeDirectoryIcon", { fg = p.muted_text })
  hl("NeoTreeDirectoryName", { fg = p.heading })
  hl("NeoTreeRootName", { fg = p.heading, bold = true })
  hl("NeoTreeNormal", { fg = p.normal_text, bg = p.window_bg_2 })
  hl("NeoTreeNormalNC", { fg = p.normal_text, bg = p.window_bg_2 })
  hl("NeoTreeCursorLine", { bg = p.accent_text })
  hl("NeoTreeCursorLineNC", { bg = p.current_line })
  hl("NeoTreeEndOfBuffer", { fg = p.window_bg_2, bg = p.window_bg_2 })
end

return M
