-- Restore the in-buffer rendering that LazyVim's markdown extra turns off.
-- LazyVim blanks heading icons and disables checkboxes, which makes
-- render-markdown.nvim look inert even though it is running.
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      heading = {
        -- Nerd Font glyphs; resolved by the JetBrainsMono fallback in
        -- ~/.config/neovide/config.toml, since SF Mono lacks this range.
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        backgrounds = {
          "RenderMarkdownH1Bg",
          "RenderMarkdownH2Bg",
          "RenderMarkdownH3Bg",
          "RenderMarkdownH4Bg",
          "RenderMarkdownH5Bg",
          "RenderMarkdownH6Bg",
        },
      },
      -- Tables: "round" draws proper box-drawing borders instead of the raw
      -- pipes, and cell = "padded" virtually pads ragged source columns so
      -- they line up without rewriting the file.
      pipe_table = {
        preset = "round",
        cell = "padded",
        alignment_indicator = "━",
      },
      checkbox = { enabled = true },
      bullet = { icons = { "●", "○", "◆", "◇" } },
      -- Show raw source only on the cursor's line, so editing stays honest
      -- while the rest of the buffer stays rendered.
      anti_conceal = { enabled = true },
    },
  },
}
