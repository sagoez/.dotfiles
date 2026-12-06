-- Omarchy themes clear Normal's background so the terminal shows through. Neovide
-- has no terminal behind it, so give Normal the Omarchy theme's background instead.
local colors_file = vim.fn.expand("~/.local/state/omarchy/current/theme/colors.toml")

if not vim.g.neovide or vim.fn.filereadable(colors_file) == 0 then
  return {}
end

local function omarchy_background()
  for line in io.lines(colors_file) do
    local bg = line:match('^%s*background%s*=%s*"(#%x+)"')
    if bg then
      return bg
    end
  end
end

local function fill_background()
  local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
  if normal.bg then
    return
  end
  local bg = omarchy_background()
  if bg then
    normal.bg = bg
    vim.api.nvim_set_hl(0, "Normal", normal)
  end
end

-- Registered while lazy.nvim reads the specs, before any colorscheme is applied,
-- and fires again on Omarchy's theme hot-reload.
vim.api.nvim_create_autocmd("ColorScheme", { callback = fill_background })

return {}
