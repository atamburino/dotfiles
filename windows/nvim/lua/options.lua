require "nvchad.options"

-- add yours here!

-- mouse: click, scroll, drag-select and resize splits in every mode
vim.o.mouse = "a"

-- Treesitter: compile parsers with MinGW gcc (the tree-sitter CLI looks for MSVC cl.exe by default)
if vim.fn.has "win32" == 1 and vim.fn.executable "gcc" == 1 then
  vim.env.CC = "gcc"
end

-- undo history survives saves and restarts (u / <Space>u to go back)
vim.o.undofile = true

-- Autosave: ~1s after you stop editing, and immediately when you switch
-- files/windows or leave nvim. Skips formatting (see configs/conform.lua).
local function autosave(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  local bo = vim.bo[buf]
  if not bo.modified or not bo.modifiable or bo.readonly or bo.buftype ~= "" then
    return
  end
  if vim.api.nvim_buf_get_name(buf) == "" then
    return -- unnamed buffer, nowhere to save
  end
  vim.g.autosaving = true
  vim.api.nvim_buf_call(buf, function()
    vim.cmd "silent! lockmarks update"
  end)
  vim.g.autosaving = false
end

local timers = {}
local group = vim.api.nvim_create_augroup("AutoSave", { clear = true })

vim.api.nvim_create_autocmd({ "InsertLeave", "TextChanged" }, {
  group = group,
  callback = function(args)
    local buf = args.buf
    local t = timers[buf]
    if t and not t:is_closing() then
      t:stop()
      t:close()
    end
    timers[buf] = vim.defer_fn(function()
      timers[buf] = nil
      -- don't save while you're back in insert mode typing
      if vim.fn.mode():sub(1, 1) ~= "i" then
        autosave(buf)
      end
    end, 1000)
  end,
})

vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost", "VimLeavePre" }, {
  group = group,
  callback = function(args)
    autosave(args.buf)
  end,
})

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
