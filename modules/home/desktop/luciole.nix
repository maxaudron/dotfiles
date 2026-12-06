{
  lib,
  config,
  luciole,
  ...
}:
{
  imports = [ luciole.homeModules.default ];

  options.my.desktop.luciole = {
    enable = lib.mkEnableOption "luciole";
  };

  config = lib.mkIf config.my.desktop.luciole.enable {
    programs.luciole = {
      enable = true;
      settings = {
        browser = {
          # view_mode = "grid";
          show_hidden = true;
        };
      };
    };
  };
}
