local function rule(match, effects)
    effects.match = match
    hl.window_rule(effects)
end
for _, c in ipairs({ "^(org\\.wezfurlong\\.wezterm)$", "^(gnome-control-center)$", "^(pavucontrol)$", "^(nm-connection-editor)$" }) do
    rule({ class = c }, { tile = true })
end
rule({ class = "^(org\\.gnome\\.)" }, { rounding = 12 })
for _, c in ipairs({ "^(org\\.gnome\\.Calculator)$", "^(gnome-calculator)$", "^(galculator)$", "^(blueman-manager)$",
                     "^(org\\.gnome\\.Nautilus)$", "^(xdg-desktop-portal)$", "^(zoom)$" }) do
    rule({ class = c }, { float = true })
end
rule({ class = "^(steam)$", title = "^(notificationtoasts)" }, { no_initial_focus = true, pin = true })
rule({ class = "^(firefox)$", title = "^(Picture-in-Picture)$" }, { float = true })

hl.layer_rule({ match = { namespace = "^(quickshell)$" }, no_anim = true })
hl.layer_rule({ match = { namespace = "^dms:.*" }, no_anim = true })
hl.layer_rule({ match = { namespace = "vicinae" }, blur = true, ignore_alpha = 0, no_anim = true })
