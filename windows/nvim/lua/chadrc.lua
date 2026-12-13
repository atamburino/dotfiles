-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "rex",

	-- hl_override = {
	-- 	Comment = { italic = true },
	-- 	["@comment"] = { italic = true },
	-- },
}

M.nvdash = {
	load_on_startup = true,

	buttons = {
		{ txt = "  Find File", keys = "ff", cmd = "Telescope find_files" },
		{ txt = "  Recent Files", keys = "fo", cmd = "Telescope oldfiles" },
		{ txt = "󰈭  Find Word", keys = "fw", cmd = "Telescope live_grep" },
		{ txt = "  File Tree", keys = "e", cmd = "NvimTreeToggle" },
		{ txt = "  Restore Session", keys = "s", cmd = "lua require('persistence').load()" },
		{ txt = "  Config", keys = "c", cmd = "cd " .. vim.fn.stdpath("config") .. " | Telescope find_files" },
		{ txt = "󱥚  Themes", keys = "th", cmd = ":lua require('nvchad.themes').open()" },
		{ txt = "  Mappings", keys = "ch", cmd = "NvCheatsheet" },
		{ txt = "󰒲  Lazy", keys = "l", cmd = "Lazy" },
		{ txt = "  Mason", keys = "m", cmd = "Mason" },
		{ txt = "  Quit", keys = "q", cmd = "qa" },

		{ txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
		{
			txt = function()
				local stats = require("lazy").stats()
				local ms = math.floor(stats.startuptime) .. " ms"
				return "  Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms
			end,
			hl = "NvDashFooter",
			no_gap = true,
			content = "fit",
		},
		{ txt = "─", hl = "NvDashFooter", no_gap = true, rep = true },
	},
}
-- File tree styled to the Rex palette
M.base46.hl_override = {
	NvimTreeNormal = { bg = "statusline_bg" },
	NvimTreeNormalNC = { bg = "statusline_bg" },
	NvimTreeEndOfBuffer = { fg = "statusline_bg", bg = "statusline_bg" },
	NvimTreeWinSeparator = { fg = "one_bg2", bg = "black" },
	NvimTreeCursorLine = { bg = "black2" },
	NvimTreeRootFolder = { fg = "orange", bold = true },
	NvimTreeFolderIcon = { fg = "orange" },
	NvimTreeFolderName = { fg = "white" },
	NvimTreeOpenedFolderName = { fg = "white", bold = true },
	NvimTreeEmptyFolderName = { fg = "light_grey" },
	NvimTreeFolderArrowOpen = { fg = "orange" },
	NvimTreeFolderArrowClosed = { fg = "grey_fg" },
	NvimTreeIndentMarker = { fg = "one_bg3" },
	NvimTreeGitDirty = { fg = "yellow" },
	NvimTreeGitNew = { fg = "green" },
	NvimTreeGitDeleted = { fg = "red" },
	NvimTreeGitIgnored = { fg = "grey_fg" },
	NvimTreeSpecialFile = { fg = "orange", bold = true },
}

M.base46.hl_add = {
	RexButton = { fg = "black", bg = "orange", bold = true },
}

M.ui = {
	tabufline = {
		lazyload = false, -- always show, even with a single buffer
		order = { "treeOffset", "dash", "buffers", "tabs", "btns" },
		modules = {
			-- show a "Dashboard" tab while nvdash is open (it isn't a listed buffer)
			dash = function()
				local dash = vim.g.nvdash_buf
				if not (dash and vim.api.nvim_buf_is_valid(dash) and vim.fn.bufwinid(dash) ~= -1) then
					return ""
				end
				-- bright when focused, dimmed when e.g. the file tree has focus
				local hl = vim.api.nvim_get_current_buf() == dash and "TbBufOn" or "TbBufOff"
				return "%#" .. hl .. "#  󰕮  Dashboard  "
			end,
		},
	},

	statusline = {
		order = { "mode", "file", "button", "git", "%=", "lsp_msg", "%=", "diagnostics", "lsp", "cwd", "cursor" },
		modules = {
			button = function()
				return require("configs.button").module()
			end,
		},
	},
}

-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M
