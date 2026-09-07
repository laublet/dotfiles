-- https://github.com/nvim-treesitter/nvim-treesitter (main branch, requires Neovim 0.12+)
-- https://github.com/nvim-treesitter/nvim-treesitter-textobjects (main branch, standalone)
-- https://github.com/windwp/nvim-ts-autotag

return {
  -- Treesitter: parser installer + queries (highlighting, folds, injections)
  {
    "nvim-treesitter/nvim-treesitter",
    -- main branch is now the default (no branch = "master")
    build = ":TSUpdate",
    cond = not vim.g.vscode,
    lazy = false, -- main does NOT support lazy-loading
    init = function()
      -- Workaround for Neovim 0.12 async-parsing bug (neovim/neovim#41340):
      -- highlights render on first pass then get cleared and never re-set,
      -- especially with language injections (TSX, markdown code fences, etc.).
      -- Forcing synchronous parsing eliminates the flash. Must be set BEFORE
      -- any buffer opens.
      vim.g._ts_force_sync_parsing = true
    end,
    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- Parsers are installed via build = ":TSUpdate" and :TSInstall.
      -- The install() API is not available during lazy.nvim config phase.

      -- Treesitter highlighting: Neovim 0.12 core handles this.
      -- Start per-buffer on FileType. Skip the "diff" FILETYPE (diff parser maps
      -- @diff.plus/@diff.minus to DiffAdd/DiffDelete, conflicting with diffview's
      -- own diff highlighting), but NOT diff-MODE buffers: for a lua/tsx file shown
      -- in a diff, we WANT treesitter syntax colors on the added/deleted lines.
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local buf = args.buf
          local ft = vim.bo[buf].filetype
          if ft == "" or ft == "diff" then
            return
          end
          -- Skip non-regular buffers (nofile/acwrite/help/quickfix/oil)
          local ok, bt = pcall(function() return vim.bo[buf].buftype end)
          if not ok or bt ~= "" then
            return
          end
          pcall(vim.treesitter.start, buf)
        end,
      })

      -- Folds: treesitter-based
      vim.o.foldmethod = "expr"
      vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.o.foldenable = true
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99

      -- Indentation: treesitter-based
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local buf = args.buf
          local ok, bt = pcall(function() return vim.bo[buf].buftype end)
          if ok and bt == "" then
            pcall(function()
              vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end)
          end
        end,
      })
    end,
  },

  -- Textobjects: select/move semantic units (function, class, parameter)
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    -- main branch: standalone API (no longer a treesitter module)
    branch = "main",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      local select = require("nvim-treesitter-textobjects.select")
      local move = require("nvim-treesitter-textobjects.move")

      require("nvim-treesitter-textobjects").setup({
        select = { lookahead = true },
        move = { set_jumps = true },
      })

      -- Select textobjects (charwise: v, or operator-pending: o)
      vim.keymap.set({ "x", "o" }, "af", function() select.select_textobject("@function.outer", "textobjects") end, { desc = "around function" })
      vim.keymap.set({ "x", "o" }, "if", function() select.select_textobject("@function.inner", "textobjects") end, { desc = "inner function" })
      vim.keymap.set({ "x", "o" }, "ac", function() select.select_textobject("@class.outer", "textobjects") end, { desc = "around class" })
      vim.keymap.set({ "x", "o" }, "ic", function() select.select_textobject("@class.inner", "textobjects") end, { desc = "inner class" })
      vim.keymap.set({ "x", "o" }, "aa", function() select.select_textobject("@parameter.outer", "textobjects") end, { desc = "around argument" })
      vim.keymap.set({ "x", "o" }, "ia", function() select.select_textobject("@parameter.inner", "textobjects") end, { desc = "inner argument" })

      -- Move: next/prev function start/end
      vim.keymap.set({ "n", "x", "o" }, "]m", function() move.goto_next_start("@function.outer", "textobjects") end, { desc = "Next function start" })
      vim.keymap.set({ "n", "x", "o" }, "[m", function() move.goto_previous_start("@function.outer", "textobjects") end, { desc = "Prev function start" })
      vim.keymap.set({ "n", "x", "o" }, "]M", function() move.goto_next_end("@function.outer", "textobjects") end, { desc = "Next function end" })
      vim.keymap.set({ "n", "x", "o" }, "[M", function() move.goto_previous_end("@function.outer", "textobjects") end, { desc = "Prev function end" })

      -- Move: next/prev class start/end
      vim.keymap.set({ "n", "x", "o" }, "]c", function() move.goto_next_start("@class.outer", "textobjects") end, { desc = "Next class start" })
      vim.keymap.set({ "n", "x", "o" }, "[c", function() move.goto_previous_start("@class.outer", "textobjects") end, { desc = "Prev class start" })
      vim.keymap.set({ "n", "x", "o" }, "]C", function() move.goto_next_end("@class.outer", "textobjects") end, { desc = "Next class end" })
      vim.keymap.set({ "n", "x", "o" }, "[C", function() move.goto_previous_end("@class.outer", "textobjects") end, { desc = "Prev class end" })
    end,
  },

  -- Autotag: auto close/rename HTML tags
  {
    "windwp/nvim-ts-autotag",
    cond = not vim.g.vscode,
    event = "InsertEnter",
    opts = {},
  },
}
