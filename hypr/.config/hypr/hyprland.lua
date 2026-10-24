-- Keep the configuration modular.
require("custom/env")
require("custom/input")
require("custom/keybindings")
require("custom/looknfeel")
require("custom/monitors")
require("custom/windows")

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("dunst")
end)

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

hl.window_rule({
    -- Ignore maximize requests from all apps.
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland.
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})
