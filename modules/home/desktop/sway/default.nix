{
  config,
  lib,
  machineName,
  ...
}:

let
  machineConfig = ./specifics/${machineName}.nix;
in
{
  imports = [
    ./keybinds.nix
    ./input.nix
    ./theme.nix
  ]
  ++ lib.optional (builtins.pathExists machineConfig) machineConfig;

  options.my.desktop.sway = {
    enable = lib.mkEnableOption "sway";
  };

  config = lib.mkIf config.my.desktop.sway.enable {
    my.desktop.rofi.enable = true;
    my.desktop.noctalia.enable = true;

    wayland.windowManager.sway = {
      enable = true;
      wrapperFeatures = {
        gtk = true;
        base = true;
      };

      systemd.enable = true;

      config = {
        modifier = "Mod4";
        focus = {
          newWindow = "smart";
          followMouse = "yes";
        };
      };

      xwayland = true;
    };
  };
}
