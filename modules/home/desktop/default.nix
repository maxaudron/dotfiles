{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./common.nix
    ./luciole.nix

    ./hyprland
    ./mango
    ./sway
    ./umbriel

    ./noctalia
    ./waybar
    ./rofi
  ];

  options.my.desktop.enable = lib.mkEnableOption "desktop";

  config = lib.mkIf config.my.desktop.enable {
    home.packages = with pkgs; [
      quasselClient

      discord
      unstable.teamspeak6-client
      filezilla
    ];

    my.progs = {
      firefox.enable = true;
    };

    my.desktop.luciole.enable = true;
  };
}
