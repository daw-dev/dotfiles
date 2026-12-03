hl.on("hyprland.start", function()
  -- noctalia shell
  hl.exec_cmd("noctalia")

  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=Hyprland")

  hl.exec_cmd("systemctl --user start hyprland-session.target")

  hl.exec_cmd("udiskie --notify &")
end)
