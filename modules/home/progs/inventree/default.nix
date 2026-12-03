{
  lib,
  config,
  pkgs,
  ...
}:

{
  options.my.progs.inventree = {
    enable = lib.mkEnableOption "inventree";
  };

  config = lib.mkIf config.my.progs.inventree.enable {
    home.packages = with pkgs; [
      (inventree-part-import.overridePythonAttrs (prev: {
        version = "1.10.0";

        src = pkgs.fetchFromGitHub {
          owner = "30350n";
          repo = "inventree-part-import";
          rev = "cea2dd54bf0099d43ae823ef797680229e30b185";
          hash = "sha256-dbuwdMTZ4JQKW/lZ6SwNtymGSSlWWYg1Ro46pBDklf0=";
        };

        # upstream dropped [project.scripts] at this rev -> no $out/bin/*.
        # (replaces your postPatch = null)
        postPatch = ''
          cat >> pyproject.toml <<'EOF'

          [project.scripts]
          inventree-part-import = "inventree_part_import.cli:inventree_part_import"
          EOF
        '';

        doCheck = false;

        dependencies = prev.dependencies ++ [
          (pkgs.python3Packages.callPackage ./gmssl.nix { })
        ];

        patches = [
          # ./lcsc.patch
          ./digikey.patch
        ];
      }))
    ];
  };
}
