local wezterm = require 'wezterm'
local config = {}
local act = wezterm.action

config.color_scheme = 'Tokyo Night'
config.enable_tab_bar = false
config.window_close_confirmation = 'NeverPrompt'
config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 12
config.default_prog = { 'distrobox', 'enter', 'kali' }
config.default_cursor_style = 'BlinkingBar'

config.enable_scroll_bar = true
config.colors = {
  scrollbar_thumb = '#414868', 
}

config.mouse_bindings = {
  {
    event = { Down = { streak = 1, button = { WheelUp = 1 } } },
    mods = 'NONE',
    action = act.ScrollByLine(-2), 
  },
  {
    event = { Down = { streak = 1, button = { WheelDown = 1 } } },
    mods = 'NONE',
    action = act.ScrollByLine(2),  
  },
}

config.keys = {
  { key = 'v', mods = 'ALT', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 's', mods = 'ALT', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
  { key = 'x', mods = 'ALT', action = act.CloseCurrentPane { confirm = false } },
}

return config
