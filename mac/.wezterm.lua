local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.font = wezterm.font("MesloLGS Nerd Font Mono")
config.font_size = 14.0

config.enable_tab_bar = true

config.window_background_opacity = 0.9
config.macos_window_background_blur = 20

config.window_decorations = "RESIZE"

config.color_scheme = "Catppuccin Macchiato"
config.window_padding = {
  left = 8,
  right = 8,
  top = 8,
  bottom = 8,
}
config.audible_bell = "Disabled"
config.default_cursor_style = "SteadyBar"
config.keys = {
  {
    key = "Space",
    mods = "CTRL|SHIFT",
    action = wezterm.action.ActivateCopyMode,
  },
}

return config
