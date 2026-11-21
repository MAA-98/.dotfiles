-- ~/.config/nvim/lua/xcode/palette_high_contrast_dark.lua

local light_green = "#C4EE98"
local dark_green = "#97BE71"
local yellow = "#D6C765" -- corrected
local light_orange = "#F2A55F"
local dark_orange = "#FF8879" -- corrected
local light_teal = "#C1F8EB"
local dark_teal = "#83C7BC" -- corrected
local light_purple = "#E1D0FC"
local dark_purple = "#C6A3F9"

return {
  -- UI Colors
  normal_text = "#ffffff",
  muted_text = "#6D6D71",
  accent_text = "#2088FF", --corrected, made brighter
  editor_bg = "#201f24",
  window_bg = "#292a2f", -- lighter gray
  window_bg_2 = "#202129", -- darker gray
  border = "#404147",
  editor_pane_split = "#000000",
  
  selection = "#464D5D",
  current_line = "#303138",
  cursor = "#ffffff",

  -- Editor Colors
  plain_text = "#ffffff",
  comments = dark_green,
  documentation_markup = dark_green, 
  documentation_markup_keywords = light_green,
  marks = light_green,

  strings = dark_orange,
  characters = yellow,
  numbers = yellow,
  regex_literals = dark_orange, 
  regex_literal_numbers = yellow,

  regex_literal_capture_names = dark_teal,
  regex_literal_character_class_names = dark_purple,
  regex_literal_operators = "#ffffff",

  keywords = "#FF84B7", --corrected
  preprocessor_statements = light_orange,
  urls = "#8DABF9",
  attributes = "#E0B891",
  type_declarations = "#8ADDFB",
  other_declarations = "#70C1E2",

  project_class_names = light_teal,
  project_function_and_method_names = dark_teal,
  project_constants = dark_teal,
  project_type_names = light_teal,
  project_properties_and_globals = dark_teal,
  project_preprocessor_macros = light_orange,

  other_class_names = light_purple,
  other_function_and_method_names = dark_purple,
  other_constants = dark_purple,
  other_type_names = light_purple,
  other_properties_and_globals = dark_purple,
  other_preprocessor_macros = light_orange,

  heading = "#ffffff",
}
