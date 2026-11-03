return {
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "latte",
      background = {
        light = "latte",
        dark = "mocha",
      },
      integrations = {
        blink_cmp = true,
        gitsigns = true,
        grug_far = true,
        lsp_trouble = true,
        mason = true,
        markdown = true,
        noice = true,
        notify = true,
        snacks = true,
        treesitter = true,
        which_key = true,
        native_lsp = {
          enabled = true,
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
        },
      },
    },
  },
  {
    "ellisonleao/gruvbox.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      contrast = "hard", -- "hard", "soft", or "" (medium)
      transparent_mode = false,
    },
    config = function(_, opts)
      require("gruvbox").setup(opts)

      local function set_contrast(level)
        opts.contrast = level
        require("gruvbox").setup(opts)
        -- (re)apply so the new contrast takes effect
        vim.cmd.colorscheme("gruvbox")
        vim.notify("gruvbox contrast: " .. (level == "" and "medium" or level), vim.log.levels.INFO)
      end

      -- :GruvboxContrast hard|soft|medium
      vim.api.nvim_create_user_command("GruvboxContrast", function(cmd)
        local level = cmd.args == "medium" and "" or cmd.args
        set_contrast(level)
      end, {
        nargs = 1,
        complete = function()
          return { "hard", "soft", "medium" }
        end,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      -- dark background -> gruvbox, light background -> catppuccin-latte
      colorscheme = function()
        local function apply()
          local want = vim.o.background == "light" and "catppuccin-latte" or "gruvbox"
          if vim.g.colors_name ~= want then
            vim.cmd.colorscheme(want)
          end
        end

        apply()
        -- follow 'background' changes (terminal light/dark detection, :set bg=light)
        vim.api.nvim_create_autocmd("OptionSet", {
          pattern = "background",
          callback = apply,
          desc = "Switch colorscheme with 'background'",
        })
      end,
    },
  },
}
