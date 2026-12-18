local extras = {
  "SUPER + I", "SUPER + SHIFT + I", "CTRL + SPACE", "SUPER + A",
  "SUPER + Home", "SUPER + ALT + Home", "SUPER + code:49", "SUPER + SHIFT + code:49",
  "ALT + SPACE", "ALT + Alt_R", "XF86Display", "XF86Eject",
  "SUPER + ALT + K", "SUPER + CTRL + K", "SUPER + CTRL + ALT + F", "SUPER + CTRL + ALT + comma",
  "SUPER + CTRL + ALT + C", "SUPER + SHIFT + CTRL + ALT + C", "SUPER + ALT + code:34", "SUPER + ALT + code:35",
  "SUPER + SHIFT + CTRL + A", "SUPER + CTRL + D", "SUPER + CTRL + ALT + D", "SUPER + CTRL + ALT + E",
  "SUPER + CTRL + P", "SUPER + SHIFT + T",
  "SUPER + SHIFT + RETURN", "SUPER + SHIFT + F", "SUPER + ALT + SHIFT + F", "SUPER + SHIFT + ALT + B", "SUPER + SHIFT + N",
  "SUPER + SHIFT + CTRL + LEFT", "SUPER + SHIFT + CTRL + RIGHT", "SUPER + SHIFT + CTRL + UP", "SUPER + SHIFT + CTRL + DOWN",
  "SUPER + ALT + code:20", "SUPER + ALT + code:21", "SUPER + SHIFT + ALT + code:20", "SUPER + SHIFT + ALT + code:21",
  "SUPER + CTRL + code:20", "SUPER + CTRL + code:21", "SUPER + CTRL + SHIFT + code:20", "SUPER + CTRL + SHIFT + code:21",
  "SHIFT + XF86AudioPause", "SHIFT + XF86AudioPlay", "SHIFT + XF86AudioMute",
  "ALT + XF86AudioPlay", "ALT + SHIFT + XF86AudioPlay",
  "CTRL + XF86MonBrightnessDown", "CTRL + XF86MonBrightnessUp",
}
for _, keys in ipairs(extras) do
  hl.unbind(keys)
end
for panel = 1, 9 do
  hl.unbind("SUPER + CTRL + code:" .. (panel + 9))
end

o.rebind("SUPER + SPACE", "Launch apps", { menu = "apps" })
o.rebind("SUPER + ALT + SPACE", "Omarchy menu", { menu = "root" })
o.rebind("SUPER + P", "Pseudo window", hl.dsp.window.pseudo())
o.rebind("SUPER + CTRL + N", "Toggle nightlight", "omarchy-toggle-nightlight")
o.rebind("SUPER + CTRL + W", "Wifi controls", { panel = "omarchy.network" })
o.rebind("SUPER + CTRL + T", "Activity", { tui = "btop" })
o.rebind("SUPER + CTRL + X", "Toggle dictation", "voxtype record toggle")
o.bind_hold("F9", "Start dictation (push-to-talk)", "voxtype record start", "Stop dictation (push-to-talk)", "voxtype record stop")
o.rebind("SUPER + comma", "Dismiss last notification", { ipc = "notifications.dismissOne" })
o.rebind("SUPER + CTRL + comma", "Toggle silencing notifications", { ipc = "notifications.toggleDnd" })
o.rebind("SUPER + ALT + comma", "Invoke last notification", { ipc = "notifications.invokeLast" })
o.rebind("SUPER + XF86AudioMute", "Switch audio output", "omarchy-audio-output-switch", { locked = true })
o.rebind("XF86Calculator", "Calculator", "omacalc")
