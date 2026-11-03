-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

-- Neovide GUI settings (ignored by terminal nvim)
if vim.g.neovide then
  -- neoscroll.nvim drives scrolling in BOTH the terminal and Neovide so the
  -- feel matches. Neovide's native animation must stay off, or the same motion
  -- gets animated twice and stutters. mousescroll is owned by neoscroll's
  -- config (ver:1,hor:1) and deliberately not set here.
  vim.g.neovide_scroll_animation_length = 0.0
  vim.g.neovide_scroll_animation_far_lines = 0

  vim.g.neovide_cursor_animation_length = 0.05
  vim.g.neovide_cursor_trail_size = 0.2
  vim.g.neovide_cursor_animate_in_insert_mode = false
  vim.g.neovide_cursor_animate_command_line = false

  vim.g.neovide_position_animation_length = 0
  vim.g.neovide_refresh_rate = 60
  vim.g.neovide_refresh_rate_idle = 5
  vim.g.neovide_no_idle = false

  vim.g.neovide_floating_shadow = false
  vim.g.neovide_underline_stroke_scale = 1.0
end
