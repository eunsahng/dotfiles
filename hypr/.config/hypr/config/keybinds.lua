local Mod = _G.mainMod or "SUPER"
local terminal = _G.terminal or "kitty"

-- Move/resize windows with Mod + LMB/RMB and dragging
hl.bind(Mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(Mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Example special workspace (scratchpad)
hl.bind(Mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(Mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with Mod + scroll
hl.bind(Mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(Mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(Mod .. " + Q", hl.dsp.window.close())
hl.bind(Mod .. " + ALT + Q", hl.dsp.exec_cmd("hyprshutdown"))
hl.bind(Mod .. " + ALT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(Mod .. " + SHIFT + T", hl.dsp.window.float({ action = "toggle" }))

-- Brightness
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("serpantinum brightness lower"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("serpantinum brightness raise"), { locked = true })

-- Screenshot
hl.bind("Print", hl.dsp.exec_cmd("serpantinum screenshot"), { locked = true })
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("serpantinum screenshot --edit"), { locked = true })
hl.bind("SUPER + Print", hl.dsp.exec_cmd("serpantinum screenshot --full"), { locked = true })
hl.bind("SUPER + SHIFT + Print", hl.dsp.exec_cmd("serpantinum screenshot --full --edit"), { locked = true })

hl.bind(Mod .. " + ALT + L", hl.dsp.exec_cmd("serpantinum lock"), { repeating = true, locked = true })

hl.bind(Mod .. " + SPACE", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("serpantinum volume mic-toggle"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("serpantinum volume mute-toggle"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("serpantinum volume lower"), { repeating = true, locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("serpantinum volume raise"), { repeating = true, locked = true })

hl.bind(Mod .. " + RETURN", hl.dsp.exec_cmd(terminal))

hl.bind(Mod .. " + R", hl.dsp.exec_cmd("serpantinum reload"))
hl.bind(Mod .. " + A", hl.dsp.exec_cmd("serpantinum msg toggle volume"))
hl.bind(Mod .. " + B", hl.dsp.exec_cmd("serpantinum msg toggle system"))
hl.bind(Mod .. " + C", hl.dsp.exec_cmd("serpantinum msg toggle calendar"))
hl.bind(Mod .. " + D", hl.dsp.exec_cmd("serpantinum msg toggle launcher"))
hl.bind(Mod .. " + M", hl.dsp.exec_cmd("serpantinum msg toggle music"))
hl.bind(Mod .. " + N", hl.dsp.exec_cmd("serpantinum msg toggle network"))
hl.bind(Mod .. " + S", hl.dsp.exec_cmd("serpantinum msg toggle settings"))
hl.bind(Mod .. " + V", hl.dsp.exec_cmd("serpantinum msg toggle clipboard"))
hl.bind(Mod .. " + W", hl.dsp.exec_cmd("serpantinum msg toggle wallpaper"))


-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(Mod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(Mod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(Mod .. " + F", hl.dsp.exec_cmd("firefox"))
hl.bind(Mod .. " + P", hl.dsp.exec_cmd("prismlauncher"))
hl.bind(Mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(Mod .. " + Q", hl.dsp.window.close())
hl.bind(Mod .. " + ALT + Q", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(Mod .. " + SLASH", hl.dsp.exec_cmd(menu))

for _, item in ipairs(dirs) do
    -- 1. 포커스 이동 (Mod + key)
    local FocusKey = Mod .. " + "
    local FocusAct = hl.dsp.focus({ direction = item.dir })
    hl.bind(FocusKey .. item.vim,   FocusAct)
    hl.bind(FocusKey .. item.arrow, FocusAct)

    -- 2. 창 이동 (Mod + moveWin + key)
    local MoveKey = Mod .. " + " .. moveWin .. " + "
    local MoveAct = hl.dsp.window.move({ direction = item.dir })
    hl.bind(MoveKey .. item.vim,   MoveAct)
    hl.bind(MoveKey .. item.arrow, MoveAct)

    -- 3. 창 크기 조절 (Mod + resizeWin + key)
    local ResizeKey = Mod .. " + " .. resizeWin .. " + "
    local ResizeAct = hl.dsp.window.resize({ x = item.rx, y = item.ry, relative = true })
    hl.bind(ResizeKey .. item.vim,   ResizeAct, { repeating = true })
    hl.bind(ResizeKey .. item.arrow, ResizeAct, { repeating = true })
end

-- Switch workspaces with Mod + [0-9]
-- Move active window to a workspace with Mod + SHIFT + [0-9]
for i = 1, 10 do
  local ws = tostring(i)
  local key = tostring(i % 10)
  hl.bind(Mod .. " + " .. key, hl.dsp.exec_cmd("serpantinum msg workspace " .. ws))
  hl.bind(Mod .. " + SHIFT + " .. key, hl.dsp.exec_cmd("serpantinum msg workspace " .. ws .. " move"))
end
