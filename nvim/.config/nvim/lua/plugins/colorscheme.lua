-- macOS only: follows the `theme` script. On Linux, Omarchy owns the colorscheme.
if vim.fn.has("mac") == 0 then
  return {}
end

local state_file = vim.fn.expand("~/.local/state/theme/current")

local function read_theme()
  local f = io.open(state_file)
  if not f then
    return "darkone"
  end
  local name = f:read("*l")
  f:close()
  return name == "daylight" and "daylight" or "darkone"
end

local function apply()
  if read_theme() == "daylight" then
    vim.o.background = "light"
    vim.cmd.colorscheme("flexoki-light")
  else
    vim.o.background = "dark"
    vim.cmd.colorscheme("everforest")
  end
end

local applied

return {
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", name = "catppuccin", enabled = false },
  { "kepano/flexoki-neovim", name = "flexoki", priority = 1000 },
  {
    "neanias/everforest-nvim",
    priority = 1000,
    config = function()
      require("everforest").setup({ transparent_background_level = 0 })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        applied = read_theme()
        apply()
      end,
    },
    init = function()
      vim.api.nvim_create_autocmd("FocusGained", {
        callback = function()
          if read_theme() ~= applied then
            applied = read_theme()
            apply()
          end
        end,
      })
    end,
  },
}
