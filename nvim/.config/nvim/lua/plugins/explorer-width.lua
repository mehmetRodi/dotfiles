-- Persist the snacks explorer sidebar width across sessions.
--
-- snacks.picker has no built-in width persistence: the "sidebar" preset hard
-- codes width = 40, so a resized explorer resets on every open. This records
-- the width whenever the explorer window is resized and feeds it back as the
-- layout's starting width.

local state_file = vim.fn.stdpath("state") .. "/explorer_width"

local function read_width()
  local fd = io.open(state_file, "r")
  if not fd then
    return nil
  end
  local width = tonumber(fd:read("*l"))
  fd:close()
  -- Guard against a corrupt file or a width saved from a much wider monitor.
  if not width or width < 10 or width > 200 then
    return nil
  end
  return math.floor(width)
end

local function write_width(width)
  local fd = io.open(state_file, "w")
  if not fd then
    return
  end
  fd:write(tostring(width))
  fd:close()
end

local saved = read_width()

-- Registered here at module-eval time rather than in the spec's `init`.
-- lazy.nvim merges `opts` across duplicate specs for the same plugin but NOT
-- `init`/`config` -- the last spec wins. dashboard.lua is another
-- folke/snacks.nvim spec whose `init` defines the Apple rainbow highlight
-- groups, and an `init` here would silently clobber it.
local group = vim.api.nvim_create_augroup("explorer_width_persist", { clear = true })

vim.api.nvim_create_autocmd("WinResized", {
  group = group,
  callback = function()
    -- Snacks may not be loaded yet when an early resize fires.
    if not _G.Snacks or not Snacks.picker then
      return
    end
    -- Only the explorer picker, not every snacks picker sidebar.
    local ok, pickers = pcall(Snacks.picker.get, { source = "explorer" })
    if not ok or not pickers or not pickers[1] then
      return
    end
    local picker = pickers[1]
    local win = picker.list and picker.list.win and picker.list.win.win
    if not win or not vim.api.nvim_win_is_valid(win) then
      return
    end
    -- Only persist when this resize actually touched the explorer.
    if not vim.tbl_contains(vim.v.event.windows or {}, win) then
      return
    end
    local width = vim.api.nvim_win_get_width(win)
    if width and width >= 10 and width ~= saved then
      saved = width
      write_width(width)
    end
  end,
})

return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            layout = {
              preset = "sidebar",
              preview = false,
              layout = {
                width = saved or 40,
                -- The preset's min_width of 40 would clamp any narrower width
                -- back up on restore, so lower the floor to let it stick.
                min_width = 10,
              },
            },
          },
        },
      },
    },
  },
}
