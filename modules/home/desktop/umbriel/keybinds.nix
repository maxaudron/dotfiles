{ ... }:

{
  programs.umbriel = {
    settings = {
      keybinds =
        let
          nore = action: {
            inherit action;
            repeat = false;
          };
        in
        {
          "Mod+Return" = nore "spawn ghostty";
          "Mod+C" = nore "window-close";
          "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
          "Mod+Escape" = "session-quit";
          "Mod+Shift+Escape" = {
            action = "shortcuts-inhibit-toggle";
            allow_when_inhibited = true;
            repeat = false;
          };

          "Mod+Shift+Slash" = "cheatsheet-toggle";

          "XF86AudioRaiseVolume" = {
            action = "spawn noctalia msg volume-up";
            allow_when_locked = true;
          };
          "XF86AudioLowerVolume" = {
            action = "spawn noctalia msg volume-down";
            allow_when_locked = true;
          };
          "XF86AudioMute" = {
            action = "spawn noctalia msg volume-mute";
            allow_when_locked = true;
            repeat = false;
          };
          "XF86AudioPlay" = {
            action = "spawn noctalia msg media toggle";
            allow_when_locked = true;
            repeat = false;
          };
          "XF86AudioNext" = {
            action = "spawn noctalia msg media next";
            allow_when_locked = true;
          };
          "XF86AudioPrev" = {
            action = "spawn noctalia msg media previous";
            allow_when_locked = true;
          };
          "XF86MonBrightnessUp" = {
            action = "spawn noctalia msg brightness-up";
            allow_when_locked = true;
          };
          "XF86MonBrightnessDown" = {
            action = "spawn noctalia msg brightness-down";
            allow_when_locked = true;
          };

          "Mod+H" = "window-focus-or-output-left";
          "Mod+J" = "window-focus-or-output-down";
          "Mod+K" = "window-focus-or-output-up";
          "Mod+L" = "window-focus-or-output-right";
          "Mod+Shift+H" = "window-move-or-output-left";
          "Mod+Shift+J" = "window-move-or-output-down";
          "Mod+Shift+K" = "window-move-or-output-up";
          "Mod+Shift+L" = "window-move-or-output-right";

          "Mod+N" = "layout-toggle-split";

          # Window state and layout
          "Mod+S" = nore "window-toggle-floating";
          "Mod+Shift+S" = nore "window-focus-switch-floating";
          "Mod+P" = nore "window-toggle-pinned";
          "Mod+F" = nore "window-toggle-fullscreen";
          "Mod+Ctrl+F" = nore "window-toggle-maximize";
          "Mod+R" = "window-cycle-primary-extent";
          "Mod+Shift+R" = "window-cycle-primary-extent-back";
          "Mod+Minus" = "window-modify-primary-extent -0.02";
          "Mod+Equal" = "window-modify-primary-extent +0.02";
          "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
          "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
          "Mod+Comma" = "window-consume-left";
          "Mod+Period" = "window-consume-right";
          "Mod+Ctrl+Comma" = "window-consume-from-left";
          "Mod+Ctrl+Period" = "window-consume-from-right";
          # Needs layout.mode = "dwindle".
          # "Mod+Alt+T" = "layout-toggle-split";
          "Mod+W" = nore "column-toggle-tabbed";
          "Mod+Alt+Right" = "column-focus-tab-next";
          "Mod+Alt+Left" = "column-focus-tab-previous";
          "Mod+WheelUp" = "window-focus-left";
          "Mod+WheelDown" = "window-focus-right";
          "Mod+O" = nore "overview-toggle";
          # Optional live window overview, independent of the workspace overview.
          # "Mod+Shift+O" = { action = "overview-toggle spread", repeat = false };

          # Workspaces
          "Mod+1" = "workspace-switch 1";
          "Mod+2" = "workspace-switch 2";
          "Mod+3" = "workspace-switch 3";
          "Mod+4" = "workspace-switch 4";
          "Mod+5" = "workspace-switch 5";
          "Mod+6" = "workspace-switch 6";
          "Mod+7" = "workspace-switch 7";
          "Mod+8" = "workspace-switch 8";
          "Mod+9" = "workspace-switch 9";
          "Mod+Shift+1" = "window-move-to-workspace 1";
          "Mod+Shift+2" = "window-move-to-workspace 2";
          "Mod+Shift+3" = "window-move-to-workspace 3";
          "Mod+Shift+4" = "window-move-to-workspace 4";
          "Mod+Shift+5" = "window-move-to-workspace 5";
          "Mod+Shift+6" = "window-move-to-workspace 6";
          "Mod+Shift+7" = "window-move-to-workspace 7";
          "Mod+Shift+8" = "window-move-to-workspace 8";
          "Mod+Shift+9" = "window-move-to-workspace 9";

          # Scratchpad
          # "Mod+Shift+Space" = nore "window-move-to-scratchpad";
          # "Mod+Space" = "scratchpad-toggle";
          # "Mod+Ctrl+Space" = nore "window-restore-from-scratchpad";
          # "Mod+Tab" = "scratchpad-focus-next";
        };
    };
  };
}
