dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

omarchy_preinstalled_bindings = false
omarchy_default_gestures = false
require("default.hypr.omarchy")

require("hypr.monitors")
require("hypr.input")
require("hypr.omarchy3")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")
require("hypr.rules")

require("default.hypr.toggles")
