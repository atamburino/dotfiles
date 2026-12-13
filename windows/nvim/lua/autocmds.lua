require "nvchad.autocmds"

-- Make dashboard buttons clickable: a left click on a button runs it
vim.api.nvim_create_autocmd("FileType", {
  pattern = "nvdash",
  callback = function(args)
    vim.keymap.set("n", "<LeftRelease>", function()
      local pos = vim.fn.getmousepos()
      if pos.winid ~= vim.api.nvim_get_current_win() then
        return
      end
      for _, btn in ipairs(require("nvchad.nvdash").key_lines or {}) do
        if btn.i == pos.line and btn.cmd then
          vim.cmd(btn.cmd)
          return
        end
      end
    end, { buffer = args.buf, desc = "Click dashboard button" })
  end,
})
