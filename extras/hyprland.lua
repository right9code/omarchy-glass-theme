-- omarchy-theme-extras: glass
-- Glass's Hyprland look. While Glass is the active theme, Omarchy loads this
-- file in place of the border colors it generates from colors.toml: frosted
-- blur behind every window and layer surface, softly translucent panes, and
-- an icy glass edge on the focused window.
--
-- Omarchy never runs Lua from a theme installed with `omarchy theme install`,
-- so this takes effect only for a hand-written theme folder like this one.

local active_border_color = { colors = { "rgba(7fd4f5ee)", "rgba(c9ecffdd)", "rgba(4fa8ccee)" }, angle = 45 }
local inactive_border_color = "rgba(5d738699)"

hl.config({
  general = {
    gaps_in = 4,
    gaps_out = 8,
    border_size = 2,
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    rounding = 14,
    rounding_power = 2.4,
    active_opacity = 0.9,
    inactive_opacity = 0.82,
    fullscreen_opacity = 1,

    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      new_optimizations = true,
      xray = false,
      noise = 0.012,
      contrast = 0.95,
      brightness = 0.95,
      vibrancy = 0.2,
      vibrancy_darkness = 0.1,
      popups = true,
      special = true,
    },

    shadow = {
      enabled = true,
      range = 18,
      render_power = 3,
      color = "rgba(02060acc)",
      color_inactive = "rgba(02060a66)",
    },
  },

  misc = {
    -- Shown wherever no wallpaper is drawn: Glass's darkest shade.
    background_color = 0x070b10,
  },
})

-- The bar and dock stay frosted; their faintest pixels (the clear-bar mist and
-- other ghosts) are left sharp so they stay crisp over the wallpaper.
hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-dock)$" },
  blur = true,
  ignore_alpha = 0.3,
})

-- Frosted cards, menus, notifications and other shell panels. The full-screen
-- scrims behind them sit below 0.55 alpha, so they stay sharp and only the
-- translucent cards are blurred.
hl.layer_rule({
  match = {
    namespace = "^(omarchy-menu|omarchy-dock-apps|omarchy-dock-preview|omarchy-keyboard-panel|omarchy-clipboard|omarchy-emojis|omarchy-polkit|omarchy-reminders|omarchy-image-selector|omarchy-network-qr|omarchy-fingerprint|omarchy-notifications|omarchy-osd)$",
  },
  blur = true,
  ignore_alpha = 0.55,
})
