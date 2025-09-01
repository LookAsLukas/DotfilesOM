local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.show_new_tab_button_in_tab_bar = false
config.enable_scroll_bar = true
config.show_close_tab_button_in_tabs = false
config.font_size = 12
config.color_scheme = 'Catppuccin Mocha'

config.window_frame = {
    active_titlebar_bg = '#2a2a45',
    inactive_titlebar_bg = '#2a2a45',
}

config.window_padding = {
    left = 2,
    right = 2,
    top = 0,
    bottom = 0,
}

config.colors = {
  tab_bar = {
    background = '#2a2a45',

    active_tab = {
      bg_color = '#181825',
      fg_color = '#c0c0c0',
    },

    inactive_tab = {
      bg_color = '#0b0b16',
      fg_color = '#808080',
    },

    inactive_tab_hover = {
      bg_color = '#3b3052',
      fg_color = '#909090',
      italic = true,
    },

    new_tab = {
      bg_color = '#2a2a45',
      fg_color = '#808080',
    },

    new_tab_hover = {
      bg_color = '#2f2f4a',
      fg_color = '#909090',
      italic = true,
    },
  },
}

config.leader = {
    key = 'a',
    mods = 'CTRL',
    timeout_milliseconds = 2000,
}
config.keys = {
    {
        key = '-',
        mods = 'LEADER',
        action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
    },
    {
        key = '\\',
        mods = 'LEADER',
        action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
    },
    {
        key = 'LeftArrow',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Left',
    },
    {
        key = 'RightArrow',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Right',
    },
    {
        key = 'UpArrow',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Up',
    },
    {
        key = 'DownArrow',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Down',
    },
    {
        key = 'LeftArrow',
        mods = 'CTRL|ALT',
        action = wezterm.action.AdjustPaneSize { 'Left', 1 },
    },
    {
        key = 'RightArrow',
        mods = 'CTRL|ALT',
        action = wezterm.action.AdjustPaneSize { 'Right', 1 },
    },
    {
        key = 'UpArrow',
        mods = 'CTRL|ALT',
        action = wezterm.action.AdjustPaneSize { 'Up', 1 },
    },
    {
        key = 'DownArrow',
        mods = 'CTRL|ALT',
        action = wezterm.action.AdjustPaneSize { 'Down', 1 },
    },
    {
        key = 'x',
        mods = 'LEADER',
        action = wezterm.action.CloseCurrentPane { confirm = false },
    },
    {
        key = 'c',
        mods = 'LEADER',
        action = wezterm.action.CloseCurrentTab { confirm = false },
    },
    {
        key = 'n',
        mods = 'LEADER',
        action = wezterm.action.SpawnTab 'CurrentPaneDomain',
    },
}
for i = 0, 9 do
    table.insert(config.keys, {
        key = tostring(i),
        mods = 'LEADER',
        action = wezterm.action.ActivateTab(i - 1),
    })
end

return config
