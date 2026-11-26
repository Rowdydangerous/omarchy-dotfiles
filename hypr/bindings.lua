-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Restored from Omarchy 3 (~/.config/hypr/bindings.conf.bak.1778948731)
o.bind("SUPER + E", "File manager", { omarchy = "nautilus" })
o.bind("SUPER + SHIFT + V", "VPN", "gtk-launch piavpn")
o.bind("SUPER + ALT + O", "Opencode", { tui = "opencode" })

-- Logitech MX Keys examples:
-- SUPER + SHIFT + S was Google Maps; unbind so only the screenshot runs.
hl.unbind("SUPER + SHIFT + S")
o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
o.bind("SUPER + H", nil, "voxtype record toggle")
o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- SUPER + SHIFT + M was Music (Spotify); override to Google Messages.
hl.unbind("SUPER + SHIFT + M")
o.bind("SUPER + SHIFT + M", "Google Messages", { webapp = "https://messages.google.com/web/conversations", focus = true })
o.bind("SUPER + SHIFT + T", "To Do", { webapp = "https://to-do.live.com/tasks/" })

-- SUPER + SHIFT + C was Calendar (Hey); override to gcal-tui.
hl.unbind("SUPER + SHIFT + C")
o.bind("SUPER + SHIFT + C", "GCAL", { tui = "gcal-tui" })

-- Bring a workspace to the currently focused monitor without replacing the
-- default workspace, window-move, group, or bar-panel number bindings.
for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  o.bind(
    "SUPER + CTRL + ALT + " .. key,
    "Bring workspace " .. workspace .. " to this monitor",
    hl.dsp.focus({ workspace = tostring(workspace), on_current_monitor = true })
  )
end

-- cogitator-v2-super-space-begin
-- While engaged, SUPER+SPACE toggles the Application Cogitator; otherwise
-- it falls through to the stock Omarchy menu. Managed by cogitator-v2;
-- delete this block (or run `cogitator uninstall`) to restore stock keys.
hl.unbind("SUPER + SPACE")
o.bind("SUPER + SPACE", "Cogitator menu", "/home/rowdy/.config/cogitator-v2/cogitator-menu")
o.rebind("SUPER + ALT + SPACE", "Cogitator applications", "/home/rowdy/.config/cogitator-v2/cogitator-menu apps")
-- cogitator-v2-super-space-end

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.bind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end
