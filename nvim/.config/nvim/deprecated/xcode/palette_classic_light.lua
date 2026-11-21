-- ~/.config/nvim/lua/xcode/palette_classic_light.lua

return {
  bg = "#ffffff",
  bg2 = "#f3f3f3",
  fg = "#1f1f1f",
  muted = "#666666",
  comment = "#7a7a7a",

  red = "#c91b00",
  orange = "#b76e00",
  yellow = "#9a7b00",
  green = "#007a3d",
  cyan = "#007c8a",
  blue = "#005ecc",
  purple = "#8a3ffc",

  border = "#d0d0d0",
  sel = "#e6e6e6",
  cursorline = "#f0f0f0",

    -- UI colors expected by xcode.theme
    normal_text = fg,
    muted_text = muted,
    accent_text = blue,
    editor_bg = bg,
    window_bg = bg2,
    window_bg_2 = bg2,
    editor_pane_split = border,
    selection = sel,
    current_line = cursorline,
    cursor = fg,

    -- Syntax colors expected by xcode.theme
    plain_text = fg,
    comments = comment,
    documentation_markup = comment,
    documentation_markup_keywords = purple,
    marks = red,

    strings = red,
    characters = orange,
    numbers = purple,

    regex_literals = red,
    regex_literal_numbers = purple,
    regex_literal_capture_names = cyan,
    regex_literal_character_class_names = purple,
    regex_literal_operators = fg,

    keywords = purple,
    preprocessor_statements = orange,
    urls = blue,
    attributes = orange,
    type_declarations = blue,
    other_declarations = cyan,

    project_class_names = cyan,
    project_function_and_method_names = blue,
    project_constants = purple,
    project_type_names = cyan,
    project_properties_and_globals = blue,
    project_preprocessor_macros = orange,

    other_class_names = purple,
    other_function_and_method_names = purple,
    other_constants = purple,
    other_type_names = purple,
    other_properties_and_globals = purple,
    other_preprocessor_macros = orange,

    heading = blue,
}