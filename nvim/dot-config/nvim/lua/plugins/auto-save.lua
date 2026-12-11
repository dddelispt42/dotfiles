return {
  {
    "okuuva/auto-save.nvim",
    -- Do NOT lazy-load this on `InsertLeave`/`TextChanged`: those are the events
    -- the plugin itself hooks, so deferring on them means it never loads and
    -- never saves. Load at startup, like the other custom specs here.
    opts = {
      enabled = true, -- start auto-save when the plugin is loaded
      trigger_events = {
        immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
        defer_save = { "InsertLeave", "TextChanged" }, -- saved after `debounce_delay`
        cancel_deferred_save = { "InsertEnter" },
      },
      condition = nil, -- nil = default (modifiable + modified buffers)
      write_all_buffers = false,
      noautocmd = false,
      lockmarks = false,
      debounce_delay = 1000, -- 1s idle before a deferred save
      debug = false,
    },
  },
}
