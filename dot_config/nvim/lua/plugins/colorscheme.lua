-- ~/.config/nvim/lua/plugins/colorscheme.lua
-- Follows the desktop light/dark mode written by ~/.local/bin/theme.
-- Running instances switch when `theme` sends them SIGUSR1.

local function apply_theme()
  local mode = "dark"
  local f = io.open(vim.fn.expand("~/.local/state/theme"), "r")
  if f then
    mode = f:read("l") == "light" and "light" or "dark"
    f:close()
  end
  vim.o.background = mode
  vim.cmd.colorscheme("catppuccin") -- latte for light, mocha for dark
end

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    lazy = false,
    opts = {
      background = { light = "latte", dark = "mocha" },
      -- Show the terminal's own background (the theme palette) instead of catppuccin's
      transparent_background = true,
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      apply_theme()
      vim.api.nvim_create_autocmd("Signal", {
        pattern = "SIGUSR1",
        callback = function()
          apply_theme()
          vim.cmd.redraw({ bang = true })
        end,
      })
    end,
  },
}
