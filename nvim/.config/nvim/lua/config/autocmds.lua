-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local function disable_comment_italics()
  local comment = vim.api.nvim_get_hl(0, { name = "Comment", link = false })
  comment.italic = false
  comment.cterm = vim.tbl_extend("force", comment.cterm or {}, { italic = false })
  vim.api.nvim_set_hl(0, "Comment", comment)
end

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = disable_comment_italics,
  desc = "Disable italics for comments",
})

disable_comment_italics()
