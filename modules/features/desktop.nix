{ ... }:
{
  flake.nixosModules.desktop =
    { pkgs, ... }:
    {
      services.displayManager.ly.enable = true;
      services.libinput.enable = true;

      # niri + Xwayland
      programs.niri.enable = true;
      programs.xwayland.enable = true;

      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      xdg.portal.enable = true;
      xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-wlr ];
    };
}
