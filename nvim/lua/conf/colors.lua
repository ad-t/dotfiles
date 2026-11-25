local gruxbox_material = {
  "sainnhe/gruvbox-material",
  lazy = false,
  priority = 1000,
  config = function()
    vim.g.gruvbox_material_background = 'soft'
    -- For better performance
    vim.g.gruvbox_material_better_performance = 1
  end,
}

local kanagawa = {
  "rebelot/kanagawa.nvim", lazy = false,
  priority = 1000,
  opts = {
    theme = "dragon",
    transparent = true,
    background = {
      dark = "dragon",
      light = "lotus"
    },
    colors = {
      theme = {
        all = {
          ui = {
            bg_gutter = "none",
          }
        }
      }
    },
    overrides = function(colors)
      local theme = colors.theme
      return {
        NormalFloat = { bg = "none" },
        FloatBorder = { bg = "none" },
        FloatTitle = { bg = "none" },
        NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },
        LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
        MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
        Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },  -- add `blend = vim.o.pumblend` to enable transparency
        PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
        PmenuSbar = { bg = theme.ui.bg_m1 },
        PmenuThumb = { bg = theme.ui.bg_p2 },
      }
    end,
  }
}

local gruvbox = {
  "ellisonleao/gruvbox.nvim",
  priority = 1000 ,
  config = true,
  opts = function ()
    return {
      contrast = "hard",
      transparent_mode = false,
      overrides = {
        SignColumn = { link = "LineNr" },
        DiagnosticError = { link = "GruvboxRedSign" },
        DiagnosticWarn = { link = "GruvboxYellowSign" },
        DiagnosticInfo = { link = "GruvboxGreenSign" },
        DiagnosticHint = { link = "GruvboxBlueSign" },
      }
    }
  end
}

return {
  gruxbox_material,
  kanagawa,
  gruvbox,
}
