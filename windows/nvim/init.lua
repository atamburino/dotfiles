-- `nvim <folder>`: cd into it so the tree, finder and sessions use that project.
-- Also accepts Git Bash style paths (/c/Users/...) typed in PowerShell.
do
  local arg = vim.fn.argc() == 1 and vim.fn.argv(0) or nil
  if arg and arg ~= "" then
    local drive, rest = arg:match "^/(%a)/(.*)$"
    if drive and vim.fn.has "win32" == 1 and not vim.uv.fs_stat(arg) then
      arg = drive:upper() .. ":/" .. rest
      vim.api.nvim_buf_set_name(0, arg)
    end
    if vim.fn.isdirectory(arg) == 1 then
      vim.cmd.cd(vim.fn.fnameescape(arg))
    end
  end
end

vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)
