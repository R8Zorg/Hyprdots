-- User keybind overrides.
-- Add, override, or rebind keybinds here.
--
-- =============================================================================
-- KEYBIND RULES & SYNTAX
-- =============================================================================
-- • bind("MODS", "KEY", action, [options])
-- • unbind("MODS", "KEY")
--
-- Supported modifiers:
--   "SUPER", "SHIFT", "CTRL", "ALT", or combinations like "SUPER SHIFT", "SUPER ALT"
--
-- Actions:
--   • exec_cmd("command")       -> launches a terminal command or script
--   • dispatch("dispatcher", [arg]) -> triggers a Hyprland dispatcher (e.g. killactive, togglefloating)
--
-- =============================================================================
-- EXAMPLES
-- =============================================================================
--

-- NOTE ON LUA REBINDS:
--   Yes — same rule as Hyprlang applies in practice: if a key combo is already bound,
--   unbind("MODS", "KEY") first, then bind(...) it to the new action.
--   This keeps behavior explicit and avoids duplicate/conflicting binds.
--
-- 1. ADDING A BRAND NEW KEYBIND (combo not used by default):
--    bind("SUPER", "Z", exec_cmd("ghostty"), { description = "Launch Ghostty" })
--    bind("SUPER SHIFT", "V", exec_cmd("pavucontrol"), { description = "Audio Control" })
--    bind("SUPER", "X", dispatch("killactive"), { description = "Close active window" })
--
-- 2. OVERRIDING AN EXISTING COMBO WITH A DIFFERENT APP/COMMAND:
--    -- To replace what SUPER+Return opens (default: kitty):
--    unbind("SUPER", "Return")
--    bind("SUPER", "Return", exec_cmd("ghostty"), { description = "Launch Ghostty" })
--
-- 3. REBINDING / MOVING AN ACTION TO A NEW KEY COMBINATION:
--    -- Example: Move File Manager from SUPER+E to SUPER+F, and use SUPER+E for Emacs:
--    unbind("SUPER", "E")       -- unbind default file manager from SUPER+E
--    unbind("SUPER", "F")       -- unbind whatever SUPER+F was doing (default: fake fullscreen)
--    bind("SUPER", "F", exec_cmd("$HOME/.config/hypr/scripts/LaunchFileManager.sh '$files' 'kitty'"), { description = "File manager" })
--    bind("SUPER", "E", exec_cmd("emacsclient -c -a 'emacs'"), { description = "Launch Emacs" })
--
-- 4. REBINDING COMPOSITOR DISPATCHERS (e.g. workspace, fullscreen, floating):
--    unbind("SUPER", "Q")
--    bind("SUPER", "Q", dispatch("killactive"), { description = "Close active window" })
--    unbind("SUPER", "F") -- default fakefullscreen
--    bind("SUPER SHIFT", "F", dispatch("fullscreen", "0"), { description = "Toggle fullscreen" })
--    bind("SUPER ALT", "W", dispatch("workspace", "special:scratchpad"), { description = "Toggle scratchpad" })
--
-- 5. BIND OPTIONS (locked, repeating):
--    -- locked = true     -> runs even when lockscreen is active (e.g. media keys)
--    -- repeating = true  -> repeats when key is held down (e.g. volume / brightness)
--    bind("CTRL ALT", "bracketright", exec_cmd("$HOME/.config/hypr/scripts/Brightness.sh --inc"), { description = "Brightness up", repeating = true })
--    bind("", "XF86AudioMute", exec_cmd("$HOME/.config/hypr/scripts/Volume.sh --toggle"), { description = "Mute audio", locked = true })
--
-- =============================================================================
local user_keybinds_helper = nil
do
  local source = (debug.getinfo(1, "S") or {}).source or ""
  local source_path = source:match("^@(.+)$")
  local source_dir = source_path and source_path:match("^(.*)/[^/]+$") or nil
  local home = os.getenv("HOME") or ""
  local candidate_paths = {
    source_dir and (source_dir .. "/../lua/user_keybinds_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/lua/user_keybinds_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/user_keybinds_helper.lua") or nil,
  }

  local tried_paths = {}
  for _, helper_path in ipairs(candidate_paths) do
    if helper_path then
      table.insert(tried_paths, helper_path)
      local f = io.open(helper_path, "r")
      if f then
        f:close()
        local loaded_ok, loaded_helpers = pcall(dofile, helper_path)
        if loaded_ok and type(loaded_helpers) == "table" and loaded_helpers.bind then
          user_keybinds_helper = loaded_helpers
          break
        end
      end
    end
  end

  if not user_keybinds_helper then
    error("Failed to load user_keybinds_helper.lua from: " .. table.concat(tried_paths, ", "))
  end
end
local exec_cmd = user_keybinds_helper.exec_cmd
local dispatch = user_keybinds_helper.dispatch
local bind = user_keybinds_helper.bind
local unbind = user_keybinds_helper.unbind


-- unbind("SUPER SHIFT", "E")
-- bind("SUPER CTRL", "E", exec_cmd("$HOME/.config/hypr/scripts/Kool_Quick_Settings.sh"))


-- UNBIND REGION
unbind("SUPER SHIFT", "E")
unbind("SUPER", "B")
unbind("SUPER", "R")
unbind("SUPER", "Return")
unbind("SUPER", "T")

unbind("SUPER", "H")
unbind("SUPER", "J")
unbind("SUPER", "K")
unbind("SUPER", "L")

unbind("SUPER SHIFT", "H")
unbind("SUPER SHIFT", "J")
unbind("SUPER SHIFT", "K")
unbind("SUPER SHIFT", "L")

unbind("SUPER CTRL", "H")
unbind("SUPER CTRL", "J")
unbind("SUPER CTRL", "K")
unbind("SUPER CTRL", "L")

unbind("SUPER ALT", "H")
unbind("SUPER ALT", "J")
unbind("SUPER ALT", "K")
unbind("SUPER ALT", "L")

unbind("SUPER CTRL", "S")
unbind("SUPER SHIFT", "Return")
unbind("SUPER CTRL ALT", "B")
unbind("CTRL ALT", "W")
unbind("SUPER SHIFT", "K")
unbind("CTRL ALT", "L")
unbind("SUPER SHIFT", "Print")
unbind("SUPER CTRL", "Print")
unbind("SUPER CTRL SHIFT", "Print")
unbind("SUPER SHIFT", "S")

unbind("SUPER", "left")
unbind("SUPER", "right")
unbind("SUPER", "up")
unbind("SUPER", "down")

unbind("SUPER SHIFT", "left")
unbind("SUPER SHIFT", "right")
unbind("SUPER SHIFT", "up")
unbind("SUPER SHIFT", "down")

unbind("SUPER CTRL", "left")
unbind("SUPER CTRL", "right")
unbind("SUPER CTRL", "up")
unbind("SUPER CTRL", "down")

unbind("SUPER ALT", "left")
unbind("SUPER ALT", "right")
unbind("SUPER ALT", "up")
unbind("SUPER ALT", "down")

unbind("SUPER CTRL", "D")
unbind("SUPER", "E")
unbind("SUPER SHIFT", "N")
unbind("SUPER CTRL ALT", "B")
unbind("SUPER CTRL", "B")
unbind("SUPER ALT", "B")
unbind("SUPER", "B")
unbind("SUPER", "D")
unbind("SUPER", "W")
unbind("SUPER SHIFT", "W")
unbind("SUPER CTRL SHIFT", "S")
unbind("CTRL ALT", "P")
unbind("SUPER", "Print")
unbind("", "Print")

unbind("ALT_L", "SHIFT_L")
unbind("SHIFT_L", "ALT_L")


-- BIND REGION
bind("SUPER ALT", "T", exec_cmd("$HOME/.config/hypr/scripts/Dropterminal.sh kitty"), {description = "DropDown terminal"})
bind("SUPER CTRL", "E", exec_cmd("$HOME/.config/hypr/scripts/Kool_Quick_Settings.sh"), {description = "Quick settings menu"})
bind("SUPER", "T", exec_cmd("kitty"), {description = "Open terminal"})
bind("SUPER", "M", exec_cmd("$HOME/.config/hypr/scripts/KeyBinds.sh"), {description = "help / cheat sheet"})
bind("SUPER SHIFT", "T", exec_cmd("$HOME/.config/hypr/scripts/ThemeChanger.sh #Global theme switcher"), {description = "Global theme switcher using Wallust"})
bind("SUPER", "B", exec_cmd("pkill -SIGUSR1 waybar"), {description = "ide/Show waybar"})
bind("SUPER CTRL", "P", exec_cmd("$HOME/.config/hypr/scripts/LockScreen.sh"), {description = "Lock screen"})
bind("SUPER CTRL", "Q", exec_cmd("$HOME/.config/hypr/scripts/KillActiveProcessByName.sh"), {description = "Terminate active process by name"})
bind("SUPER CTRL SHIFT", "Q", exec_cmd("hyprctl kill"), {description = "Terminate window via hyprctl"})
bind("SUPER CTRL", "S", exec_cmd("$HOME/.config/hypr/scripts/ScreenShot.sh --area"), {description = "Screenshot area"})
bind("SUPER CTRL SHIFT", "S", exec_cmd("flameshot gui"), {description = "Screenshot via Flameshot"})
bind("SUPER", "E", exec_cmd("kitty yazi"), {description = "Yazi file manager"})
bind("SUPER SHIFT", "E", exec_cmd("thunar"), {description = "Thunar file manager"})
bind("SUPER SHIFT", "N", exec_cmd("noctalia msg panel-toggle control-center notifications"), { description = "notification center" })
bind("SUPER", "D", exec_cmd("noctalia msg panel-toggle launcher"), { description = "Noctalia launcher" })
bind("SUPER", "W", exec_cmd("noctalia msg panel-toggle wallpaper"), { description = "Noctalia wallpaper picker" })
bind("SUPER SHIFT", "W", exec_cmd("$HOME/.config/hypr/scripts/WallpaperSelect.sh"), { description = "select wallpaper" })
bind("CTRL ALT", "P", exec_cmd("noctalia msg panel-toggle session"), { description = "Noctalia session menu" })
bind("", "Print", exec_cmd("grimblast --notify --expire-time 700 copysave screen"), { description = "Screenshot all screens" })
bind("SUPER SHIFT", "S", exec_cmd("hyprscreenshot"), { description = "Screenshot area via Hyprscreenshot" })


bind("SUPER SHIFT", "H", dispatch("resizeactive", "-50 0"), { description = "resize left (-50)", repeating = true })
bind("SUPER SHIFT", "L", dispatch("resizeactive", "50 0"), { description = "resize right (+50)", repeating = true })
bind("SUPER SHIFT", "K", dispatch("resizeactive", "0 -50"), { description = "resize up (-50)", repeating = true })
bind("SUPER SHIFT", "J", dispatch("resizeactive", "0 50"), { description = "resize down (+50)", repeating = true })


bind("SUPER CTRL", "H", dispatch("movewindow", "l"), { description = "move window left" })
bind("SUPER CTRL", "L", dispatch("movewindow", "r"), { description = "move window right" })
bind("SUPER CTRL", "K", dispatch("movewindow", "u"), { description = "move window up" })
bind("SUPER CTRL", "J", dispatch("movewindow", "d"), { description = "move window down" })


bind( "SUPER", "H", hl.dsp.focus({ direction = "left" }))
bind( "SUPER", "L", hl.dsp.focus({ direction = "right" }))
bind( "SUPER", "K", hl.dsp.focus({ direction = "up" }))
bind( "SUPER", "J", hl.dsp.focus({ direction = "down" }))

-- -- MY BINDS
bind("SUPER", "V", exec_cmd("Throne"), {description = "Launch Throne"})
bind("SUPER SHIFT", "V", exec_cmd("VirtualBox"), {description = "Launch VirtualBox"})
bind("SUPER CTRL", "T", exec_cmd("Telegram"), {description = "Launch Telegram"})
bind("SUPER CTRL", "D", exec_cmd("vesktop"), {description = "Launch Vesktop"})
bind("SUPER SHIFT", "D", exec_cmd("discord"), {description = "Launch Discord"})
-- bind("SUPER CTRL", "O", exec_cmd("obs"), {description = "Launch OBS"})


unbind("SUPER", "SPACE")
unbind("SUPER CTRL", "F")
bind("SUPER CTRL", "F", dispatch("togglefloating", ""), { description = "Float current window" })

unbind("SUPER ALT", "SPACE")
bind( "SUPER ALT", "F", exec_cmd("$HOME/.config/hypr/scripts/Float-all-Windows.sh"), { description = "Float all windows" })

unbind("SUPER CTRL", "SPACE")
bind( "SUPER SHIFT CTRL", "F", exec_cmd("$HOME/.config/hypr/scripts/float.all.samesize.lua"), { description = "Float all windows same size" })


-- OBS
-- Start/end  record
bind("", "Muhenkan", hl.dsp.pass({ window = [[class:com\.obsproject\.Studio]] }))
-- Stop/continue record
bind("", "Hangul_Hanja", hl.dsp.pass({ window = [[class:com\.obsproject\.Studio]] }))
-- Off/on microphone
bind("", "Hangul", hl.dsp.pass({ window = [[class:com\.obsproject\.Studio]] }))
