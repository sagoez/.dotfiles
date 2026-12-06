require("config.remote_clipboard").setup()
-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.relativenumber = false

-- Use bacon-ls for Rust diagnostics instead of rust-analyzer's checkOnSave.
-- Must be set BEFORE the lang.rust extra loads, so it lives here in options.
vim.g.lazyvim_rust_diagnostics = "bacon-ls"

if vim.g.neovide then
  -- The macOS `font` script writes ~/.local/state/theme/font; Omarchy has no such file.
  vim.o.guifont = "JetBrainsMono Nerd Font:h12"
  local f = io.open(vim.fn.expand("~/.local/state/theme/font"))
  if f then
    local family = f:read("*l")
    f:close()
    if family and family ~= "" then
      vim.o.guifont = family:gsub(" ", "\\ ") .. ":h14"
    end
  end
end
