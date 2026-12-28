-- Gaming window rules
-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/
--
-- The `immediate = true` effect tears the window (skips vsync → less input
-- latency) but only kicks in while the game is fullscreen AND the only thing
-- visible on that monitor. Requires general.allow_tearing = true (look_feel.lua).
--
-- Finding the class/title of a game window:
--   windowed:  hyprctl clients | grep -iB1 -A3 <game>
--   fullscreen (focused window):  hyprctl activewindow

-- Minecraft (vanilla / official launcher). The game window's title is the
-- version, e.g. "Minecraft 1.21.4"; the "Minecraft Launcher" window is not matched.
hl.window_rule({
    name = "minecraft-vanilla",
    match = { title = "^Minecraft [0-9]" },
    fullscreen = true,
    idle_inhibit = "fullscreen",
    no_anim = true,
    immediate = true,
})

-- Prism / ATLauncher / MultiMC etc: the instance name becomes the window title
-- and WM_CLASS. Uncomment and adjust "class" (verified via `hyprctl activewindow`).
-- hl.window_rule({
--     name = "minecraft-prism",
--     match = { class = ".*my-instance-name.*" },
--     fullscreen = true,
--     idle_inhibit = "fullscreen",
--     no_anim = true,
--     immediate = true,
-- })

-- Emulators: force fullscreen + tear. Names cover common WM_CLASSes.
local emulator_classes = {
  ""
}
for _, cl in ipairs(emulator_classes) do
    hl.window_rule({
        name = "emulator-" .. cl,
        match = { class = "^" .. cl .. "$" },
        fullscreen = true,
        idle_inhibit = "fullscreen",
        no_anim = true,
        immediate = true,
    })
end


--LEGO® Batman™: Legacy of the Dark Knight
-- hl.window_rule({
--     name = "faugus-proton-game",
--     match = {title = "^LEGO.* "},
--     monitor = "HDMI-A-1",
--     float = false ,
--     fullscreen = true,
--     -- Proton games often spawn a preview/loading window, then try to drop out
--     -- of fullscreen and jump monitors once the real window appears. Ignore the
--     -- app's fullscreen toggles so the game stays fullscreen where we put it.
--     suppress_event = "fullscreen",
--     idle_inhibit = "fullscreen",
--     no_anim = true,
--     immediate = true,
-- })
