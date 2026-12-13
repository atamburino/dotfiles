return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- needed for format on save
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "lua", "luadoc", "printf", "vim", "vimdoc",
        "c_sharp", "typescript", "tsx", "javascript", "python",
        "json", "yaml", "toml", "dockerfile", "powershell", "bash",
        "html", "css", "markdown", "markdown_inline", "gitignore", "xml",
      },
    },
  },

  -- visual undo history: <Space>u
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = { { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Undo history" } },
  },

  -- session restore: <Space>qs (this folder), <Space>ql (last session)
  {
    "folke/persistence.nvim",
    event = "BufReadPre",
    opts = {},
    keys = {
      { "<leader>qs", function() require("persistence").load() end, desc = "Restore session for this folder" },
      { "<leader>ql", function() require("persistence").load { last = true } end, desc = "Restore last session" },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    -- Workaround: on Windows, in a git repo with changed/untracked files, nvim-tree
    -- loops forever (100% CPU, nvim freezes) because its folder path uses backslashes
    -- while git's file paths use forward slashes, so a "walk up to the root" loop in
    -- git/utils.lua never reaches its end. Hand it the folder with forward slashes.
    config = function(_, opts)
      local git_utils = require "nvim-tree.git.utils"
      local orig = git_utils.project_files_to_project_dirs
      git_utils.project_files_to_project_dirs = function(project_files, cwd)
        return orig(project_files, (cwd:gsub("\\", "/")))
      end
      require("nvim-tree").setup(opts)
    end,
    opts = {
      -- always show hidden and gitignored files (.github, .env, bin/, etc.)
      filters = { dotfiles = false, git_ignored = false, custom = {} },
      view = { width = 32, signcolumn = "no" },
      renderer = {
        -- header showing the current folder name, e.g. "  Andy"
        root_folder_label = function(path)
          return "  " .. vim.fn.fnamemodify(path, ":t")
        end,
        highlight_opened_files = "name",
        highlight_git = "name",
        indent_width = 2,
        indent_markers = {
          enable = true,
          icons = { corner = "└", edge = "│", item = "│", bottom = "─", none = " " },
        },
        icons = {
          git_placement = "after",
          padding = " ",
          glyphs = {
            git = {
              unstaged = "●",
              staged = "✓",
              unmerged = "",
              renamed = "➜",
              untracked = "+",
              deleted = "✗",
              ignored = "◌",
            },
          },
        },
      },
    },
  },
}
