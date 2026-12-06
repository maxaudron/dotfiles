{
  lib,
  config,
  mangowm,
  ...
}:

{
  imports = [ mangowm.hmModules.mango ];

  options.my.desktop.mango = {
    enable = lib.mkEnableOption "mango";
  };

  config = lib.mkIf config.my.desktop.mango.enable {
    wayland.windowManager.mango = {
      enable = true;
      settings = {
        bind = [
          "SUPER,Return,spawn,ghostty"
          "SUPER,Space,spawn,noctalia msg panel-toggle launcher"
        ];
      };
    };
  };
}
