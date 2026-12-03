#!/usr/bin/env nu

# Parse current monitor data
let monitors = (hyprctl monitors all -j | from json)

# Find any connected monitor that isn't the laptop screen
let ext_monitors = ($monitors | where name != "eDP-1")

if ($ext_monitors | is-empty) {
    notify-send "No external monitor found."
    exit
}

let target = ($ext_monitors | first)

# Check the mirror state of the external monitor and toggle
if $target.mirrorOf == '0' {
    # Currently mirroring -> switch to extend
    let base_cmd = 'hl.monitor({ output = "TARGET_NAME", mode = "preferred", position = "auto", scale = 1, mirror = "" })'
    let cmd = ($base_cmd | str replace "TARGET_NAME" $target.name)
    
    hyprctl eval $cmd
    notify-send $"Extended screen to ($target.name)"
} else {
    # Currently extending -> switch to mirror
    let base_cmd = 'hl.monitor({ output = "TARGET_NAME", mode = "preferred", position = "auto", scale = 1, mirror = "eDP-1" })'
    let cmd = ($base_cmd | str replace "TARGET_NAME" $target.name)

    hyprctl eval $cmd
    notify-send $"Mirrored eDP-1 to ($target.name)"
}
