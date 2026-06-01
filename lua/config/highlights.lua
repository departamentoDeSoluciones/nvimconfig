local M = {}

M.setup = function()
  local colors = {
    bg = "#333333",
    fg = "#FDFFF8",
    cursor = "#FF888A",
    selection_bg = "#7B7B7B",
    selection_fg = "#1F1F1F",

    black = "#1F1F1F",
    gray = "#7B7B7B",

    coral = "#FF5E1C",
    coral_soft = "#FF888A",
  }

  local hl = vim.api.nvim_set_hl

  -- base
  hl(0, "Normal", { fg = colors.fg, bg = colors.bg })
  hl(0, "Cursor", { fg = colors.bg, bg = colors.cursor })
  hl(0, "Visual", { fg = colors.selection_fg, bg = colors.selection_bg })

  -- syntax
  hl(0, "Comment", { fg = colors.gray })
  hl(0, "Keyword", { fg = colors.coral })
  hl(0, "Function", { fg = colors.coral_soft })
  hl(0, "Type", { fg = colors.coral })
  hl(0, "String", { fg = colors.fg })
  hl(0, "Number", { fg = colors.coral_soft })

  -- UI
  hl(0, "LineNr", { fg = colors.gray })
  hl(0, "CursorLineNr", { fg = colors.coral })
  hl(0, "StatusLine", { fg = colors.fg, bg = colors.black })
end

return M
