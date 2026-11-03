return {
  {
    "karb94/neoscroll.nvim",
    -- Runs in both the terminal and Neovide so the scroll feel is identical.
    -- Neovide's native GPU scroll animation is disabled in config/options.lua;
    -- running both animates the same motion twice and stutters.
    event = "WinScrolled",
    config = function()
      vim.opt.mousescroll = "ver:1,hor:1"

      require("neoscroll").setup({
        stop_eof = true,
        respect_scrolloff = false,
        cursor_scrolls_alone = true,
      })
    end,
  },
}
