-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.deprecation_warnings = true -- Hide deprecation warnings

local opt = vim.opt
opt.completeopt = "menu,menuone,noinsert"

vim.g.autoformat = false -- LazyVim auto format

-- Line wrap always on.
-- NOTE: LazyVim's own options set `opt.wrap = false`, but LazyVim's options are
-- loaded *before* this file (see lazyvim.config.init -> M.load("options")),
-- so setting the real option here wins. A `vim.g.wrap` variable does nothing,
-- because `wrap` is a window-local option, not a global.
opt.wrap = true

vim.opt.laststatus = 3
