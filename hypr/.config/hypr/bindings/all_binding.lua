-- Keybindings
-- See https://wiki.hypr.land/Configuring/Basics/Binds/

local terminal    = "kitty"
local fileManager = "dolphin"
local mainMod     = "SUPER" -- Windows key

-- Tide Island commands are all the same IPC call with a different method.
local function tide(method)
	return hl.dsp.exec_cmd(
		"/usr/bin/quickshell ipc --any-display -p /usr/share/tide-island call " .. method
	)
end

-- ---------------------------------------------------------------------------
-- Apps and session
-- ---------------------------------------------------------------------------

hl.bind(mainMod .. " + return",          hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + X",               hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + SHIFT + B",       hl.dsp.exec_cmd("~/.local/bin/omega-launch-browser"))
hl.bind(mainMod .. " + P",               hl.dsp.exec_cmd("rofi -show power-menu -modi power-menu:~/.local/bin/rofi-power-menu"))

-- Session exit is handled by uwsm (`uwsm stop`); no raw exit bind here.
hl.bind(mainMod .. " + SHIFT + R",       hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + ALT + L",         hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + S",       hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + SHIFT + O",       hl.dsp.exec_cmd("~/.local/bin/disableidle"))

-- Laptop display
hl.bind(mainMod .. " + F1",              function() hl.monitor({ output = "eDP-1", disabled = true }) end)
hl.bind(mainMod .. " + SHIFT + F1",      function() hl.monitor({ output = "eDP-1", disabled = false }) end)

-- Relaunch the bar (moved off SHIFT+W, which is the Tide wallpaper picker)
hl.bind(mainMod .. " + CTRL + R",        hl.dsp.exec_cmd("pkill quickshell ; tide-island & disown"))

-- Pass through to Discord
hl.bind("SUPER + F6",                    hl.dsp.pass({ window = "class:^discord$" }))

-- TUI launchers
hl.bind(mainMod .. " + CTRL + W",        hl.dsp.exec_cmd("~/.local/bin/omega-launch-wifi"))
hl.bind(mainMod .. " + CTRL + A",        hl.dsp.exec_cmd("~/.local/bin/omega-launch-audio"))
hl.bind(mainMod .. " + CTRL + B",        hl.dsp.exec_cmd("~/.local/bin/omega-launch-bluetooth"))
hl.bind(mainMod .. " + CTRL + T",        hl.dsp.exec_cmd("~/.local/bin/omega-launch-or-focus-tui btop"))

-- Screenshots
hl.bind("Print",                         hl.dsp.exec_cmd("hyprshot -m window"))
hl.bind("CTRL + Print",                  hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind("SHIFT + Print",                 hl.dsp.exec_cmd("hyprshot -z --clipboard-only -m region"))
hl.bind(mainMod .. " + SHIFT + T",       hl.dsp.exec_cmd("~/.local/bin/capture"))

-- ---------------------------------------------------------------------------
-- Windows and groups
-- ---------------------------------------------------------------------------

hl.bind(mainMod .. " + C",               hl.dsp.window.close())
hl.bind(mainMod .. " + F",               hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + V",       hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + P",       hl.dsp.window.pseudo())

hl.bind(mainMod .. " + G",               hl.dsp.group.toggle())
hl.bind(mainMod .. " + S",               hl.dsp.group.next())
hl.bind(mainMod .. " + Q",               hl.dsp.group.prev())
hl.bind(mainMod .. " + SHIFT + G",       hl.dsp.group.lock())

-- Move the focused window into a group in a given direction
hl.bind(mainMod .. " + SHIFT + H",       hl.dsp.window.move({ into_group = "l" }))
hl.bind(mainMod .. " + SHIFT + L",       hl.dsp.window.move({ into_group = "r" }))
hl.bind(mainMod .. " + SHIFT + K",       hl.dsp.window.move({ into_group = "u" }))
hl.bind(mainMod .. " + SHIFT + J",       hl.dsp.window.move({ into_group = "d" }))

-- Pull the focused window out of its group (moved off SHIFT+O, which disables idle)
hl.bind(mainMod .. " + CTRL + O",        hl.dsp.window.move({ out_of_group = true }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272",       hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",       hl.dsp.window.resize(), { mouse = true })

-- ---------------------------------------------------------------------------
-- Focus and workspaces
-- ---------------------------------------------------------------------------

hl.bind(mainMod .. " + left",            hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",           hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",              hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",            hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + H",               hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J",               hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K",               hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L",               hl.dsp.focus({ direction = "right" }))

-- Switch workspaces with mainMod + [1-9] (AZERTY keysyms)
hl.bind(mainMod .. " + ampersand",       hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + eacute",          hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + quotedbl",        hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + apostrophe",      hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + parenleft",       hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + minus",           hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + egrave",          hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + underscore",      hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + ccedilla",        hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + agrave",          hl.dsp.focus({ workspace = 10 }))

-- Move the active window to a workspace with mainMod + SHIFT + [1-9]
hl.bind(mainMod .. " + SHIFT + ampersand",  hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + eacute",     hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + quotedbl",   hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + apostrophe", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + parenleft",  hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + minus",      hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + egrave",     hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + underscore", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + ccedilla",   hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + agrave",     hl.dsp.window.move({ workspace = 10 }))

-- Scroll through existing workspaces
hl.bind(mainMod .. " + mouse_down",      hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",        hl.dsp.focus({ workspace = "e-1" }))

-- ---------------------------------------------------------------------------
-- Scratchpads (special workspaces)
-- ---------------------------------------------------------------------------

hl.bind(mainMod .. " + W",               hl.dsp.workspace.toggle_special(""))
hl.bind(mainMod .. " + Y",               hl.dsp.workspace.toggle_special("special"))
hl.bind(mainMod .. " + SHIFT + Y",       hl.dsp.window.move({ workspace = "special" }))

-- Notes: moved off H / SHIFT+H so HJKL can stay as focus and group movement
hl.bind(mainMod .. " + SHIFT + N",       hl.dsp.workspace.toggle_special("notes"))
hl.bind(mainMod .. " + CTRL + N",        hl.dsp.window.move({ workspace = "special:notes" }))

-- ---------------------------------------------------------------------------
-- Multimedia keys
-- ---------------------------------------------------------------------------

hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause",        hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- ---------------------------------------------------------------------------
-- Tide Island / QuickShell UI
-- ---------------------------------------------------------------------------

hl.bind(mainMod .. " + Tab",          tide("overview toggle"))
hl.bind(mainMod .. " + SHIFT + Left",  tide("tide swipeLeft"))
hl.bind(mainMod .. " + SHIFT + Right", tide("tide swipeRight"))
hl.bind(mainMod .. " + SHIFT + Down",  tide("tide showClock"))
hl.bind(mainMod .. " + T",             tide("tide showTimer"))
hl.bind(mainMod .. " + M",             tide("tide togglePlayer"))
hl.bind(mainMod .. " + E",             tide("tide toggleControlCenter"))
hl.bind(mainMod .. " + SHIFT + E",     tide("tide toggleWeather"))
hl.bind(mainMod .. " + CTRL + P",      tide("tide togglePowerMenu"))
hl.bind(mainMod .. " + N",             tide("tide toggleNotificationCenter"))
hl.bind(mainMod .. " + SHIFT + W",     tide("tide toggleWallpaperPicker"))
hl.bind(mainMod .. " + space",         tide("tide toggleApplicationLauncher"))
hl.bind(mainMod .. " + O",             tide("tide toggleFileShelf"))
hl.bind(mainMod .. " + V",             tide("tide toggleClipboard"))
hl.bind(mainMod .. " + SHIFT + C",     tide("tide toggleCalendar"))
hl.bind(mainMod .. " + SHIFT + F",     tide("island toggle"))
