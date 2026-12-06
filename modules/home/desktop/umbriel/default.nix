{
  lib,
  config,
  umbriel,
  machineName,
  ...
}:

let
  machineConfig = ./machines/${machineName}.nix;
in
{
  imports = [
    umbriel.homeModules.default
    ./keybinds.nix
  ]
  ++ lib.optional (builtins.pathExists machineConfig) machineConfig;

  options.my.desktop.umbriel = {
    enable = lib.mkEnableOption "umbriel";
  };

  config = lib.mkIf config.my.desktop.umbriel.enable {
    my.desktop.noctalia.enable = true;
    programs.umbriel = {
      enable = true;
      settings = {
        layout = {
          mode = "scrolling";
          gap = 14;
        };

        appearance = {
          border_width = 2;
          corner_radius = 14;

          prefer_no_csd = true;

          shadow = {
            enabled = true;
            softness = 10;
            offset_x = 2;
            offset_y = 2;
          };
        };

        input = {
          keyboard = {
            layout = "us";
            options = "compose:rctrl";
          };

          mouse = {
            accel_profile = "flat";
            sensitivity = 0.5;
          };

          focus = {
            follows_mouse = "sloppy";
          };
        };
      };
    };
  };
}
