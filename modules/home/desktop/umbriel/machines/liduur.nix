{ ... }:

{
  programs.umbriel = {
    settings.output = {
      "Samsung Electric Company Odyssey G8 HNTT600109" = {
        mode = "3840x2160@240";
        position = [ 0 0 ];
        scale = 1.0;

        focus_at_startup = true;

        vrr = "disabled";
        tearing = true;

        hdr = "auto";
        bit_depth = 10;
        # rejected (LUT-based profiles (A2B0/B2A0, D2B0/B2D0) are unsupported;
        # only matrix-shaper profiles are); falling back to EDID
        color_profile = "~/.dotfiles/misc/icc/liduur_dp1_srgb2.icc";

        min_workspaces = 5;
      };

      "LG Electronics LG ULTRAWIDE 0x01010101" = {
        mode = "2560x1080@60";
        # position = [ 3840 0 ];
        scale = 1.0;
        transform = "270";

        workspace_axis = "horizontal";
        layout = {
          mode = "scrolling";
          scrolling.default_extent_fraction = 0.3333;
        };
      };
    };
  };
}
