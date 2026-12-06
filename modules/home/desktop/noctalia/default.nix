{
  config,
  pkgs,
  lib,
  system,
  noctalia,
  ...
}:

let
  package = noctalia.packages."${system}".default;
in
{
  imports = [ noctalia.homeModules.default ];

  options.my.desktop.noctalia = {
    enable = lib.mkEnableOption "noctalia";
  };

  config = lib.mkIf config.my.desktop.noctalia.enable {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings = {
        shell = {
          time_format = "{:%H:%M}";
          date_format = "%V %Y-%m-%yd";

          polkit_agent = true;
          readline_shortcuts = true;

          umbriel_overview_type_to_launch_enabled = true;
          # launch_apps_as_systemd_services = true;
          launch_apps_custom_command = "/run/current-system/sw/bin/uwsm app -t service -- $CMD";

          mpris.blacklist = [ "firefox" ];

          corner_radius_scale = 0.55;

          font_family = "TX-02";

          animation.enable = false;

          screen_corners = {
            enable = false;
            size = 14;
          };
        };

        # configure noctalia here; defaults will
        # be deep merged with these attributes.
        bar.default = {
          position = "top";
          thickness = 34;
          background_opacity = 0.75;
          widget_spacing = 14;

          margin_ends = 0;
          margin_edge = 0;
          radius = 0;

          start = [
            "clock"
            "media"
          ];
          center = [ "workspaces" ];
          end = [
            "tray"
            "notifications"
            "control-center"
          ];
        };
        location = {
          address = "Frankfurt, Germany";
          auto_locate = false;
        };
        wallpaper = {
          enabled = true;
          fill_mode = "crop";
          directory = "~/.dotfiles/misc/wallpaper";
        };
      };
    };

    home.packages = [
      package
      pkgs.uwsm
    ];
  };
}
