return {
  -- Statusline (themed via omarchy theme system)
  {
    "nvim-lualine/lualine.nvim",
    opts = function()
      local theme_file = vim.fn.expand("~/.config/omarchy/current/theme/neovim.lua")
      local ok, _ = pcall(dofile, theme_file)
      return {
        options = {
          theme = ok and "auto" or "auto",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
        },
      }
    end,
  },
}
