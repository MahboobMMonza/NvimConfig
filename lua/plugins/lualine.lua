local function extract_hl_fg(hl)
  local fg = vim.api.nvim_get_hl(0, { name = hl, link = false }).fg
  return { fg = string.format("#%06x", fg) }
end

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons", "SmiteshP/nvim-navic" },
  opts = {
    options = {
      icons_enabled = true,
      theme = "onedark",
      component_separators = { left = "", right = "" },
      -- section_separators = { left = "", right = "" },
      -- component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "" },
      disabled_filetypes = {
        statusline = {},
        winbar = {
          "dap-repl",
          "dap-view",
          "dap-view-term",
          "dap-view-hover",
          "dap-view-help",
        },
      },
      ignore_focus = {},
      always_divide_middle = true,
      globalstatus = true,
      refresh = {
        statusline = 1000,
        tabline = 1000,
        winbar = 1000,
      },
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch", "diff", "diagnostics" },
      lualine_c = {
        {
          "filename",
          file_status = false,
        },
        {
          "navic",
          color_correction = "static",
          navic_opts = { highlights = true },
        },
      },
      lualine_x = {
        {
          function()
            if vim.bo.modified then
              return "  "
            end
            if vim.bo.readonly then
              return "  "
            end
            return ""
          end,
          color = function()
            if vim.bo.modified then
              return extract_hl_fg("DiagnosticInfo")
            end
            if vim.bo.readonly then
              return extract_hl_fg("DiagnosticWarn")
            end
            return nil
          end,
        },
        { "encoding" },
        { "fileformat" },
        { "filetype", colored = true },
      },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = { "filename" },
      lualine_x = { "location" },
      lualine_y = {},
      lualine_z = {},
    },
    tabline = {},
    winbar = {},
    inactive_winbar = {},
    extensions = { "nvim-tree", "fugitive" },
  },
}
