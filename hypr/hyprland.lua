------------------
---- MONITORS ----
------------------
-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({ output="eDP-1", position="0x0", scale=1 })
hl.monitor({
    output="desc:Dell Inc. DELL P2217H RH81R7491YCB",
    position="1920x-420",
    scale=1,
    transform=1,
})
hl.monitor({ output="", mode="preferred", position="auto", scale=1 })

--------------
---- APPS ----
--------------
terminal = "foot"
fileManager = "dolphin"
menu = "rofi -show drun -show-icons -location 2"

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function () 
  hl.exec_cmd(terminal)
  hl.exec_cmd("waybar")
  hl.exec_cmd("hyprpaper")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/
hl.env("XCURSOR_THEME", "breeze_cursor")
hl.env("HYPRCURSOR_THEME", "breeze_cursor")
hl.env("XCURSOR_SIZE", "22")
hl.env("HYPRCURSOR_SIZE", "22")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_THEME", "Adwaita-dark")

---------------
---- INPUT ----
---------------
hl.config({
    input = {
        kb_layout  = "fr",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",
        numlock_by_default = true,
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

require("binds")
require("apparence")
