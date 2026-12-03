local h = require("hyprland.keybinds.helpers")

-- 3. Control

hl.bind(h.keys(h.MAINMOD, "Q"), hl.dsp.window.close(), { description = "Close" })
hl.bind(h.keys(h.MAINMOD, "F"), hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),
  { description = "Fullscreen" })
hl.bind(h.keys(h.MAINMOD, "P"), hl.dsp.window.pin({ mode = "pin" }),
  { description = "Pin" })


-- 4. Media

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(h.ipc .. "volume-up"),
  { description = "Media: Volume up", repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(h.ipc .. "volume-down"),
  { description = "Media: Volume down", repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(h.ipc .. "volume-mute"), { description = "Media: Toggle mute" })
hl.bind(h.keys("SHIFT", "XF86AudioMute"), hl.dsp.exec_cmd(h.ipc .. "mic-mute"),
  { description = "Media: Toggle mute input" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(h.ipc .. "media toggle"), { description = "Media: Play / Pause" })
-- hl.bind("XF86AudioPause", hl.dsp.exec_cmd(h.ipc .. "media playPause"), { description = "Media: Play / Pause" })


-- 5. Screen

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(h.ipc .. "brightness-up"),
  { description = "Brightness up", repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(h.ipc .. "brightness-down"),
  { description = "Brightness down", repeating = true })
hl.bind(h.keys(h.MAINMOD, "M"), hl.dsp.exec_cmd("nu ~/.config/hypr/scripts/toggle-mirroring.nu"),
  { description = "Toggle Second Screen Mirroring" })


-- 6. Window

local arrowkey = { "Left", "Right", "Up", "Down" }
local focusdir = { "l", "r", "u", "d" }

for i = 1, 4 do
  hl.bind(h.keys(h.MAINMOD, arrowkey[i]), hl.dsp.focus({ direction = focusdir[i] }),
    { description = "Window: Focus " .. arrowkey[i] })
end
for i = 1, 4 do
  hl.bind(h.keys(h.MAINMOD, "SHIFT", arrowkey[i]), hl.dsp.window.move({ direction = focusdir[i] }),
    { description = "Window: Move " .. arrowkey[i] })
end

hl.bind(h.keys(h.MAINMOD, "mouse:272"), hl.dsp.window.drag(), { mouse = true, description = "Drag window" })
hl.bind(h.keys(h.MAINMOD, "mouse:273"), hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

hl.bind(h.keys(h.MAINMOD, "R"), hl.dsp.layout("togglesplit"), { description = "Toggle Layout Split" })
hl.bind(h.keys(h.MAINMOD, "SHIFT", "Less"), hl.dsp.layout("splitratio +0.1"),
  { repeating = true, description = "Increase Split Ratio" })
hl.bind(h.keys(h.MAINMOD, "Less"), hl.dsp.layout("splitratio -0.1"),
  { repeating = true, description = "Decrease Split Ratio" })


-- 7. Session

hl.bind(h.keys(h.MAINMOD, "ESCAPE"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle session"),
  { description = "Toggle Session Menu" })
hl.bind(h.keys(h.MAINMOD, "L"), hl.dsp.exec_cmd(h.ipc .. "session lock"), { description = "Lock" })
hl.bind(h.keys(h.MAINMOD, "SHIFT", "L"), hl.dsp.exec_cmd(h.ipc .. "session lock-and-suspend"),
  { description = "Suspend" })


-- 4. Workspaces

for i = 1, 10 do
  local key = i % 10

  hl.bind(h.keys(h.MAINMOD, key), hl.dsp.focus({ workspace = tostring(i) }), { description = "Workspace " .. i })
end

hl.bind(h.keys(h.MAINMOD, "S"), hl.dsp.workspace.toggle_special("special"),
  { description = "Toggle scratchpad" })

for i = 1, 10 do
  local key = i % 10

  hl.bind(h.keys(h.MAINMOD, "SHIFT", key), hl.dsp.window.move({ workspace = tostring(i) }),
    { description = "Send to workspace " .. i })
end

hl.bind(h.keys(h.MAINMOD, "SHIFT", "S"), hl.dsp.window.move({ workspace = "special:special" }),
  { description = "Send to scratchpad" })

hl.bind(h.keys("ALT", "TAB"), hl.dsp.focus({ workspace = "e+1" }), { description = "Next Active Workspaces" })
hl.bind(h.keys("SHIFT", "ALT", "TAB"), hl.dsp.focus({ workspace = "e-1" }), { description = "Previous Active Workspaces" })

-- 8. Secrets
hl.bind("XF86Launch2", hl.dsp.exec_cmd("~/.local/bin/random-sound.nu"))
