local h = require("hyprland.keybinds.helpers")

local function tui_app(app)
  return "ghostty -e " .. app
end

-- 2. Applications

hl.bind(h.keys(h.MAINMOD, "T"), hl.dsp.exec_cmd("ghostty"), { description = "Launch Terminal" })
hl.bind(h.keys(h.MAINMOD, "W"), hl.dsp.exec_cmd("firefox"), { description = "Launch Browser" })
hl.bind(h.keys(h.MAINMOD, "E"), hl.dsp.exec_cmd(tui_app("nu -e y")), { description = "Launch Explorer" })
hl.bind(h.keys("CTRL", "SHIFT", "ESCAPE"), hl.dsp.exec_cmd(tui_app("btop")), { description = "Launch Resource Manager" })


-- 10. Utilities

hl.bind(h.keys("PRINT"), hl.dsp.exec_cmd("hyprshot -m output -m active --clipboard-only"),
  { description = "Screenshot Screen" })
hl.bind(h.keys("CTRL", "PRINT"), hl.dsp.exec_cmd("hyprshot -m output -m active -o ~/Pictures/Screenshots"),
  { description = "Screenshot Screen and Save" })
hl.bind(h.keys("SHIFT", "PRINT"), hl.dsp.exec_cmd("hyprshot -z -m region --clipboard-only"),
  { description = "Screenshot Region" })
hl.bind(h.keys("CTRL", "SHIFT", "PRINT"), hl.dsp.exec_cmd("hyprshot -z -m region -o ~/Pictures/Screenshots"),
  { description = "Screenshot Region and Save" })
hl.bind(h.keys(h.MAINMOD, "PRINT"), hl.dsp.exec_cmd(h.ipc .. "plugin alexander/screen-toolkit:service all annotateFullscreen"),
  { description = "Annotate Screen" })
hl.bind(h.keys(h.MAINMOD, "SHIFT", "PRINT"), hl.dsp.exec_cmd(h.ipc .. "plugin alexander/screen-toolkit:service all annotate"),
  { description = "Annotate Region" })
