-- 1. Noctalia
local h = require("hyprland.keybinds.helpers")
-- LAUNCHER
hl.bind(h.keys(h.MAINMOD, "SUPER_L"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle launcher"), { release = true, description = "Toggle Launcher" })
hl.bind(h.keys(h.MAINMOD, "SUPER_R"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle launcher"), { release = true, description = "Toggle Launcher" })

-- NOCTALIA
hl.bind(h.keys(h.MAINMOD, "I"), hl.dsp.exec_cmd(h.ipc .. "settings-toggle"), { description = "Toggle Settings" })
hl.bind(h.keys(h.MAINMOD, "N"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle control-center"),
  { description = "Toggle Control Center" })
hl.bind(h.keys(h.MAINMOD, "SHIFT", "N"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle control-center notifications"),
  { description = "Toggle Notification History" })
hl.bind(h.keys(h.MAINMOD, "SHIFT", "W"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle wallpaper"),
  { description = "Toggle Wallpaper Selector" })
hl.bind(h.keys(h.MAINMOD, "SHIFT", "P"), hl.dsp.exec_cmd(h.ipc .. "settings-toggle plugins"),
  { description = "Toggle Plugins Settings" })
hl.bind(h.keys(h.MAINMOD, "K"), hl.dsp.exec_cmd(h.ipc .. "caffeine-toggle"), { description = "Toggle Keep Awake" })

-- CLIPBOARD, EMOJIS
hl.bind(h.keys(h.MAINMOD, "V"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle clipboard"), { description = "Clipboard" })
hl.bind(h.keys(h.MAINMOD, "Period"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle launcher /emo"), { description = "Emoji picker" })

-- PLUGINS
hl.bind(h.keys(h.MAINMOD, "F1"), hl.dsp.exec_cmd(h.ipc .. "panel-toggle kenn/keybind-cheatsheet:cheatsheet"),
  { description = "Toggle Cheatsheet" })
