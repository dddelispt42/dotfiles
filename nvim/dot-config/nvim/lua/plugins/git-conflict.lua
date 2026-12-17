return {
  {
    "akinsho/git-conflict.nvim",
    config = true,
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      default_mappings = true, -- disable buffer local mapping created by this plugin
      default_commands = true, -- disable commands created by this plugin
      disable_diagnostics = false, -- This will disable the diagnostics in a buffer whilst it is conflicted
      highlights = { -- They must have background color, otherwise the default color will be used
        incoming = "DiffText",
        current = "DiffAdd",
      },
    },
    -- NOTE: lazy.nvim reads `keys[1]` as lhs and `keys[2]` as rhs. A leading
    -- `"n"` (or a `mode` field) in these tables makes lazy register `n` itself
    -- as the mapping, shadowing Vim's built-in `n` (next search result).
    keys = {
      { "<leader>cO", "<Plug>(git-conflict-ours)", desc = "[c]onflict [O]urs" },
      { "<leader>cT", "<Plug>(git-conflict-theirs)", desc = "[c]onflict [T]heirs" },
      { "<leader>cB", "<Plug>(git-conflict-both)", desc = "[c]onflict [B]oth" },
      { "<leader>c0", "<Plug>(git-conflict-none)", desc = "[c]onflict n[0]ne" },
      { "[c", "<Plug>(git-conflict-prev-conflict)", desc = "[c]onflict [p]rev" },
      { "]c", "<Plug>(git-conflict-next-conflict)", desc = "[c]onflict [n]ext" },
    },
  },
}
