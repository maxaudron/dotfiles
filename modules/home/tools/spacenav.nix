{
  lib,
  config,
  pkgs,
  ...
}:

{
  options.my.tools.spacenav = {
    enable = lib.mkEnableOption "spacenav";
  };

  config = lib.mkIf config.my.tools.spacenav.enable {
    systemd.user.services.spacenav-ws = {
      Unit = {
        Description = "spacenav websocket bridge";
      };

      Service = {
        Type = "simple";
        ExecStart = "${pkgs.spacenav-ws}/bin/spacenav-ws serve";
      };

      Install = {
        WantedBy = [ "default.target" ];
      };
    };
  };
}
