{
  pkgs,
  ...
}:

{
  my = {
    games.enable = true;
    desktop = {
      enable = true;
      sway.enable = true;
      umbriel.enable = true;
      mango.enable = true;
    };

    music = {
      mpd.enable = true;
      beets.enable = true;
    };

    tools = {
      printing.enable = true;
      rust.enable = true;
      latex.enable = true;
      labels.enable = true;
    };

    progs = {
      kicad.enable = true;
      mail.enable = true;
      opencode.enable = true;
      darktable.enable = true;
      weechat.enable = true;
      inventree.enable = true;
    };
  };

  home.packages = with pkgs; [
    rallynavigator
    inkscape
    krita
    (google-cloud-sdk.withExtraComponents [ google-cloud-sdk.components.gke-gcloud-auth-plugin ])
  ];
  home.stateVersion = "26.05";
}
