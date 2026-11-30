local M = {}
local glass_tint = vim.env.REX_BLOCK ~= nil and "#292e42" or nil

local current_theme = {
  plugin = "https://github.com/folke/tokyonight.nvim",
  name = "tokyonight",
  style = "storm",
  setup = function()
    require("tokyonight").setup {
      style = "storm",
      transparent = glass_tint ~= nil,
      on_highlights = function(highlights)
        if glass_tint then
          highlights.StatusLine.bg = glass_tint
          highlights.StatusLineNC.bg = glass_tint
          highlights.CursorLine.bg = glass_tint
          highlights.ColorColumn.bg = glass_tint
        end
      end,
    }
  end,
  palette = function()
    local colors = require("tokyonight.colors").setup { style = "storm" }
    return {
      bg_dark = glass_tint or colors.bg_statusline or colors.bg_dark,
      bg_mid = glass_tint or colors.fg_gutter,
      fg = colors.fg_sidebar or colors.fg_dark or colors.fg,
      dark = colors.black or colors.bg_dark,
      blue = colors.blue,
      green = colors.green,
      magenta = colors.magenta,
      purple = colors.purple,
      yellow = colors.yellow,
      red = colors.red,
      cyan = colors.cyan,
      orange = colors.orange,
      rainbow = {
        colors.red,
        colors.yellow,
        colors.blue,
        colors.purple,
        colors.orange,
        colors.cyan,
      },
    }
  end,
}

local palette_cache

function M.get_palette()
  if not palette_cache then
    palette_cache = current_theme.palette()
  end
  return palette_cache
end

function M.invalidate_palette()
  palette_cache = nil
end

function M.setup()
  vim.pack.add({
    current_theme.plugin,
  }, { load = true })

  current_theme.setup()
  vim.cmd.colorscheme(current_theme.name)
  M.invalidate_palette()
end

M.setup()

return M
