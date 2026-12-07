self: super:

{
  teamspeak3 = super.qt5.callPackage ./teamspeak3 { };

  # quasselClient = super.qt6.callPackage ./quassel {
  #   client = true;
  #   withKDE = false;
  # };
  # quasselCore = super.qt6.callPackage ./quassel {
  #   client = false;
  #   enableDaemon = true;
  # };

  spleen = super.callPackage ./spleen { };
  gpsmaster = super.callPackage ./gpsmaster { };

  brother-ql = super.python314Packages.callPackage ./brother-ql { };

  llm-usage = super.callPackage ./llm-usage { };
  redmine-tui = super.callPackage ./redmine-tui { };

  qmk_redox = super.callPackage ../misc/qmk { };

  firefox-webserial = super.callPackage ./firefox-webserial { };

  prusa-slicer-3 = super.callPackage ./prusa-slicer { };
  libassert = super.callPackage ./prusa-slicer/libassert.nix { };
  prusa-fdm-mixer = super.callPackage ./prusa-slicer/prusa-fdm-mixer { };
  yoga = super.callPackage ./prusa-slicer/yoga.nix { };

  rallynavigator = super.callPackage ./rallynavigator { };
  turboprint = super.callPackage ./turboprint { };
  turboprint-cups-driver = super.callPackage ./turboprint/cups-driver.nix {
    turboprint = self.turboprint;
  };

  spacenav-ws = super.python3Packages.callPackage ./spacenav-ws { };
}
