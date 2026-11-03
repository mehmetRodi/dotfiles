-- Apple logo splash screen for the snacks.nvim dashboard.
-- Art: macOS Apple glyph (U+F8FF, SFNS) area-sampled to braille.
-- Pad to equal display widths because Snacks centers each header line.
local lines = vim.split([[
                        ⢀⣤⣴⣶⣿⣿
                      ⣠⣾⣿⣿⣿⣿⣿⠇
                    ⢀⣾⣿⣿⣿⣿⣿⣿⠏
                    ⣾⣿⣿⣿⣿⣿⠟⠁
                    ⠿⠿⠿⠛⠋⠁
      ⢀⣠⣤⣶⣶⣶⣶⣶⣶⣦⣤⣀⡀   ⣀⣠⣤⣶⣶⣾⣿⣿⣷⣶⣶⣤⣄⡀
   ⢀⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣄
  ⣰⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠁
 ⣼⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋
⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠁
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇
⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇
⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧
⢸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⡀
 ⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⣀
 ⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡶
  ⠘⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠁
   ⠈⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠁
     ⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠋
      ⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁
        ⠈⠛⠿⣿⣿⣿⣿⠿⠟⠋⠉⠉⠁⠈⠉⠉⠛⠻⠿⣿⣿⣿⡿⠿⠋⠁
]], "\n", { trimempty = true })
local width = 0
for _, line in ipairs(lines) do
  width = math.max(width, vim.api.nvim_strwidth(line))
end
for i, line in ipairs(lines) do
  lines[i] = line .. string.rep(" ", width - vim.api.nvim_strwidth(line))
end

-- Classic Apple rainbow: green leaf, then six bands across the body.
local palette = { "#61BB46", "#FDB827", "#F5821F", "#E03A3E", "#963D97", "#009DDC" }
local function set_rainbow_highlights()
  for i, color in ipairs(palette) do
    vim.api.nvim_set_hl(0, "AppleDashboardBand" .. i, { fg = color })
  end
end

return {
  "folke/snacks.nvim",
  init = function()
    set_rainbow_highlights()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("AppleDashboardRainbow", { clear = true }),
      callback = set_rainbow_highlights,
    })
  end,
  opts = {
    dashboard = {
      formats = {
        header = function(_, ctx)
          local text = {}
          local indent = string.rep(" ", math.max(0, math.floor(((ctx.width or width) - width) / 2)))
          for i, line in ipairs(lines) do
            local band = i <= 5 and 1 or math.min(6, math.floor((i - 6) * 6 / (#lines - 5)) + 1)
            text[i] = {
              (i > 1 and "\n" or "") .. indent .. line,
              hl = "AppleDashboardBand" .. band,
            }
          end
          return text
        end,
      },
      preset = {
        header = table.concat(lines, "\n"),
      },
    },
  },
}
