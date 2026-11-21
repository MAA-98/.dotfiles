-- ~/.config/nvim/lua/config/diagnostics.lua

vim.diagnostic.config({
  virtual_text = {    	          -- show errors/warnings inline
    prefix = "◀",		              -- a visible icon; alternatives: "●", "■", "▎"
    spacing = 2,
    severity = {
      min = vim.diagnostic.severity.WARN  -- show warnings and errors only
    },
  },
  signs = true,           	      -- show gutter signs
  update_in_insert = true,  	    -- update diagnostics while typing (optional)
  underline = true,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "always",
    header = "Diag.:",
    prefix = "➤ ",
    {
    focusable = true,
    }
  },
})

-- Helpful diagnostic utilities
local M = {}

local sev_names = {
  [vim.diagnostic.severity.ERROR] = "ERROR",
  [vim.diagnostic.severity.WARN] = "WARN",
  [vim.diagnostic.severity.INFO] = "INFO",
  [vim.diagnostic.severity.HINT] = "HINT",
}

local function format_diag(d, bufnr)
  local fname = vim.api.nvim_buf_get_name(bufnr)
  local lnum = (d.lnum or (d.range and d.range.start.line) or 0) + 1
  local col = (d.col or (d.range and d.range.start.character) or 0) + 1
  local sev = sev_names[d.severity] or "UNKNOWN"
  local src = d.source or ""
  local msg = d.message:gsub("\n", " ")
  return string.format("%s:%d:%d [%s] %s (%s)", vim.fn.fnamemodify(fname, ":."), lnum, col, sev, msg, src)
end

function M.copy_diag_at_cursor()
  local bufnr = 0
  local row = vim.api.nvim_win_get_cursor(0)[1] - 1
  local diags = vim.diagnostic.get(bufnr, { lnum = row })

  if vim.tbl_isempty(diags) then
    vim.notify("No diagnostics at cursor line", vim.log.levels.INFO)
    return
  end

  local lines = {}
  for _, d in ipairs(diags) do
    table.insert(lines, format_diag(d, bufnr))
  end

  vim.fn.setreg("+", table.concat(lines, "\n"))
  vim.notify("Copied " .. #lines .. " diagnostics to + register", vim.log.levels.INFO)
end

return M
