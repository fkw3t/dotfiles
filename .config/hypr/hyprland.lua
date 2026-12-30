local terminal = "ghostty"
local file_manager = "nautilus"
local menu = "wofi --show drun"
local browser = "brave"
local main_mod = "SUPER"

-- environment
hl.env("GTK_IM_MODULE", "fcitx")
hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
hl.env("GTK_THEME", "Adwaita:dark")
hl.env("XCOMPOSEFILE", "/home/eliabnertxmq/.XCompose")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")

-- monitors
hl.monitor({
  output = "DP-1",
  mode = "3840x2160@165",
  position = "0x0",
  scale = 1.33,
  bitdepth = 10,
})
hl.monitor({
  output = "DP-2",
  mode = "1920x1080@144",
  position = "-1080x0",
  scale = 1,
  transform = 3,
})
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- prevent false hdr modesets during browser fullscreen
hl.window_rule({ match = { class = "brave-browser" }, no_auto_hdr = true })

-- float the darling clients without matching the game
hl.window_rule({
  match = { class = "^(Riot Client|LeagueClientUx)$", xwayland = false },
  float = true,
  size = { 1280, 720 },
})

-- session autostart
hl.on("hyprland.start", function()
  hl.exec_cmd("nohup waybar --style=\"\" --config=/home/eliabnertxmq/.config/waybar/config.jsonc &")
  hl.exec_cmd("ibus-daemon -drxR --panel=disable")
  hl.exec_cmd("fcitx5 -d")
  hl.exec_cmd("swaybg -i /home/eliabnertxmq/Pictures/black-bg-4k.jpg -m fill")
  -- systemd starts swaync; only launch the client here
  hl.exec_cmd("swaync-client -swb")
  hl.exec_cmd("quickshell -p /home/eliabnertxmq/.config/quickshell/volume")
  hl.exec_cmd("nm-applet")
  hl.exec_cmd("blueman-applet")
  hl.exec_cmd("hypridle")
end)

-- appearance and input
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 12,
    border_size = 3,
    col = {
      active_border = { colors = { "rgba(ffb88157)", "rgba(ff4d4db3)" }, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },
  decoration = {
    rounding = 10,
    rounding_power = 2,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
      color = "rgba(1a1a1aee)",
    },
    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
    },
  },
  animations = { enabled = true },
  master = { new_status = "master" },
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
  },
  render = {
    send_content_type = false,
  },
  input = {
    kb_layout = "us",
    kb_variant = "intl",
    kb_model = "",
    kb_options = "muhenkan:super_l,henkan:super_r",
    kb_rules = "",
    repeat_rate = 30,
    repeat_delay = 250,
    follow_mouse = 1,
    sensitivity = -0.5,
    touchpad = { natural_scroll = false },
  },
})

-- animations
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })

-- workspace assignments
hl.workspace_rule({ workspace = "1", monitor = "DP-1" })
hl.workspace_rule({ workspace = "2", monitor = "DP-2" })

-- application and window bindings
hl.bind(main_mod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(main_mod .. " + C", hl.dsp.window.close())
hl.bind(main_mod .. " + M", hl.dsp.exit())
hl.bind(main_mod .. " + E", hl.dsp.exec_cmd(file_manager))
hl.bind(main_mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(main_mod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(main_mod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(main_mod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -zm region -d ~/Pictures/Screenshots/"))
hl.bind(main_mod .. " + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "maximized" }))
hl.bind(main_mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "set", mode = "fullscreen" }))

-- directional bindings
local directions = {
  { "LEFT", "left" }, { "RIGHT", "right" }, { "UP", "up" }, { "DOWN", "down" },
  { "H", "left" }, { "L", "right" }, { "K", "up" }, { "J", "down" },
}

for _, item in ipairs(directions) do
  hl.bind(main_mod .. " + " .. item[1], hl.dsp.focus({ direction = item[2] }))
end

for _, item in ipairs(directions) do
  hl.bind(main_mod .. " + SHIFT + " .. item[1], hl.dsp.window.swap({ direction = item[2] }))
end

-- workspace bindings
for i = 1, 10 do
  local key = i % 10
  hl.bind(main_mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(main_mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(main_mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(main_mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(main_mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(main_mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- locked volume and brightness bindings
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })

-- media keys
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
