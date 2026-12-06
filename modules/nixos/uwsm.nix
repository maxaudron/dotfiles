{ config, lib, ... }:

let
  cfg = config.home-manager.users."${config.my.user.name}";
in
{
  programs.uwsm = {
    enable = true;

    waylandCompositors = {
      hyprland = lib.mkIf cfg.my.desktop.hyprland.enable {
        prettyName = "Hyprland";
        comment = "Hyprland compositor managed by UWSM";
        binPath = "${cfg.wayland.windowManager.hyprland.package}/bin/start-hyprland";
      };

      # mangowm = lib.mkIf cfg.my.desktop.mangowm.enable {
      #   prettyName = "mangowm";
      #   comment = "Practical and Powerful wayland compositor (dwm but wayland)";
      #   binPath = "${cfg.wayland.windowManager.mango.package}/bin/sway";
      # };
    };
  };
}
