return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile", "VeryLazy" }, -- Load as soon as you open a file
  opts = {
    signs = {
      add          = { text = "┃" },
      change       = { text = "┃" },
      delete       = { text = "_" },
      topdelete    = { text = "‾" },
      changedelete = { text = "~" },
      untracked    = { text = "┆" },
    },
    signcolumn = true,          -- Keep the signs in the gutter
    current_line_blame = false, -- Set to true if you want "Git Blame" text at the end of the line

    -- Keybindings inside the plugin
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns

      local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
      end

      -- Navigation between changes
      map("n", "]c", function()
        if vim.wo.diff then return "]c" end
        vim.schedule(function() gs.next_hunk() end)
        return "<Ignore>"
      end, { expr = true, desc = "Next Git Hunk" })

      map("n", "[c", function()
        if vim.wo.diff then return "[c" end
        vim.schedule(function() gs.prev_hunk() end)
        return "<Ignore>"
      end, { expr = true, desc = "Prev Git Hunk" })

      -- Actions (Which-Key will pick these up)
      map("n", "<leader>ghp", gs.preview_hunk, { desc = "Preview Hunk" })
      map("n", "<leader>ghb", function() gs.blame_line({ full = true }) end, { desc = "Blame Line" })
      map("n", "<leader>ghs", gs.stage_hunk, { desc = "Stage Hunk" })
      map("n", "<leader>ghr", gs.reset_hunk, { desc = "Reset Hunk" })
      map("n", "<leader>ghd", gs.diffthis, { desc = "Diff This" })
    end,
  },
}
