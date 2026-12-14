-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28

-- or, changing the font size and color scheme.
config.font_size = 10
config.color_scheme = 'Darkside'

-- transparent window
config.window_background_opacity = 0.8

-- horizontal and vertical split keybindings

config.keys = {
  -- This will create a new split and run your default program inside it
  {
    key = 'R',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  {
    key = 'D',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
  },
  {
    key = 'Tab',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.ActivatePaneDirection('Next'),
  },
  {
    key = 'Tab',
    mods = 'CTRL|SHIFT|ALT',
    action = wezterm.action.ActivatePaneDirection('Prev'),
  },
}

-- Finally, return the configuration to wezterm:
return config
