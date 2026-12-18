local programs = require("programs")

local d = hl.dsp
local function run(keys, cmd, opts) hl.bind(keys, d.exec_cmd(cmd), opts) end
local function dms(keys, args, opts) run(keys, "dms ipc call " .. args, opts) end
local held = { locked = true, repeating = true }
local locked = { locked = true }
local rep = { repeating = true }

run("SUPER + T", programs.terminal)
dms("SUPER + space", "spotlight toggle")
dms("SUPER + V", "clipboard toggle")
dms("SUPER + M", "processlist focusOrToggle")
dms("SUPER + comma", "settings focusOrToggle")
dms("SUPER + N", "notifications toggle")
dms("SUPER + SHIFT + N", "notepad toggle")
dms("SUPER + Y", "dankdash wallpaper")
dms("SUPER + TAB", "hypr toggleOverview")
dms("SUPER + X", "powermenu toggle")
run("SUPER + Z", "pactl set-source-mute 0 toggle")
dms("SUPER + SHIFT + slash", "keybinds toggle hyprland")
dms("SUPER + ALT + L", "lock lock")
hl.bind("SUPER + SHIFT + E", d.exit())
dms("CTRL + ALT + Delete", "processlist focusOrToggle")
dms("CTRL + SHIFT + R", "workspace-rename open")

dms("XF86AudioRaiseVolume", "audio increment 3", held)
dms("XF86AudioLowerVolume", "audio decrement 3", held)
dms("XF86AudioMute", "audio mute", locked)
dms("XF86AudioMicMute", "audio micmute", locked)
dms("XF86AudioPause", "mpris playPause", locked)
dms("XF86AudioPlay", "mpris playPause", locked)
dms("XF86AudioPrev", "mpris previous", locked)
dms("XF86AudioNext", "mpris next", locked)
dms("CTRL + XF86AudioRaiseVolume", "mpris increment 3", held)
dms("CTRL + XF86AudioLowerVolume", "mpris decrement 3", held)
dms("XF86MonBrightnessUp", 'brightness increment 5 ""', held)
dms("XF86MonBrightnessDown", 'brightness decrement 5 ""', held)

hl.bind("SUPER + Q", d.window.close())
hl.bind("SUPER + F", d.window.fullscreen({ mode = "maximized" }))
hl.bind("SUPER + SHIFT + F", d.window.fullscreen({ mode = "fullscreen" }))
hl.bind("SUPER + SHIFT + T", d.window.float({ action = "toggle" }))
hl.bind("SUPER + W", d.group.toggle())
dms("SUPER + SHIFT + W", "window-rules toggle")
run("SUPER + SHIFT + Q", "hyprctl activewindow -j | jq -r '.pid' | xargs kill -9")

for dir, keys in pairs({ l = { "left", "H" }, d = { "down", "J" }, u = { "up", "K" }, r = { "right", "L" } }) do
    for _, k in ipairs(keys) do
        hl.bind("SUPER + " .. k, d.focus({ direction = dir }))
        hl.bind("SUPER + SHIFT + " .. k, d.window.move({ direction = dir }))
        hl.bind("SUPER + SHIFT + CTRL + " .. k, d.window.move({ monitor = dir }))
    end
end
for k, dir in pairs({ left = "l", right = "r", H = "l", J = "d", K = "u", L = "r" }) do
    hl.bind("SUPER + CTRL + " .. k, d.focus({ monitor = dir }))
end

for _, k in ipairs({ "Page_Down", "U" }) do
    hl.bind("SUPER + " .. k, d.focus({ workspace = "e+1" }))
    hl.bind("SUPER + SHIFT + " .. k, d.window.move({ workspace = "e+1" }))
end
for _, k in ipairs({ "Page_Up", "I" }) do
    hl.bind("SUPER + " .. k, d.focus({ workspace = "e-1" }))
    hl.bind("SUPER + SHIFT + " .. k, d.window.move({ workspace = "e-1" }))
end
for _, k in ipairs({ "down", "U", "mouse_down" }) do
    hl.bind("SUPER + CTRL + " .. k, d.window.move({ workspace = "e+1" }))
end
for _, k in ipairs({ "up", "I", "mouse_up" }) do
    hl.bind("SUPER + CTRL + " .. k, d.window.move({ workspace = "e-1" }))
end
hl.bind("SUPER + mouse_down", d.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", d.focus({ workspace = "e-1" }))

for i = 1, 9 do
    hl.bind("SUPER + " .. i, d.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. i, d.window.move({ workspace = i }))
end
hl.bind("SUPER + S", d.workspace.toggle_special())
hl.bind("SUPER + SHIFT + S", d.window.move({ workspace = "special" }))

hl.bind("SUPER + bracketleft", d.layout("preselect l"))
hl.bind("SUPER + bracketright", d.layout("preselect r"))
hl.bind("SUPER + R", d.layout("togglesplit"))
hl.bind("SUPER + CTRL + F", d.window.resize({ x = 2560, y = 1440 }))

hl.bind("SUPER + mouse:272", d.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", d.window.resize(), { mouse = true })
hl.bind("SUPER + code:20", d.window.resize({ x = -100, y = 0, relative = true }))
hl.bind("SUPER + code:21", d.window.resize({ x = 100, y = 0, relative = true }))
hl.bind("SUPER + minus", d.window.resize({ x = -256, y = 0, relative = true }), rep)
hl.bind("SUPER + equal", d.window.resize({ x = 256, y = 0, relative = true }), rep)
hl.bind("SUPER + SHIFT + minus", d.window.resize({ x = 0, y = -144, relative = true }), rep)
hl.bind("SUPER + SHIFT + equal", d.window.resize({ x = 0, y = 144, relative = true }), rep)

run("Print", "dms screenshot")
run("CTRL + Print", "dms screenshot full")
run("ALT + Print", "dms screenshot window")
hl.bind("SUPER + SHIFT + P", d.dpms({ action = "toggle" }))
