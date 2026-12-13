-- Clickable statusline button: left click toggles the file tree
local M = {}

-- Neovim calls this on click via %@v:lua.RexButtonClick@
-- button is "l" (left), "r" (right) or "m" (middle)
function _G.RexButtonClick(_, _, button)
  if button == "l" then
    vim.cmd "NvimTreeToggle"
  end
end

M.module = function()
  return "%@v:lua.RexButtonClick@%#RexButton#   Files %*%X "
end

return M
