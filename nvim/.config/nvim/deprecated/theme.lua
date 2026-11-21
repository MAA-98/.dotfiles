-- ~/.config/nvim/lua/config/theme.lua

local M = {}

local function is_dark_mode()
  local handle = io.popen("defaults read -g AppleInterfaceStyle 2>/dev/null")
  if not handle then
    return false
  end

  local result = handle:read("*a") or ""
  handle:close()
  return result:match("Dark") ~= nilt
end

function M.set_theme()
  local palette = is_dark_mode()
    and require("xcode.palette_high_contrast_dark")
    or require("xcode.palette_classic_light")

  require("xcode.theme").setup(palette)

  vim.cmd("highlight Folded guibg=NONE gui=bold,italic,underline cterm=NONE guisp=NONE")
end

function M.setup_commands()
  vim.api.nvim_create_user_command("ReloadTheme", function()
    vim.cmd.colorscheme("xcode")
  end, { force = true })
end

return M
