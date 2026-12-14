{ ... }:
{
  # System-level replacement for home.pointerCursor (gtk + x11).
  flake.nixosModules.cursor =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        pkgs.catppuccin-cursors.mochaMauve
      ];

      environment.sessionVariables = {
        XCURSOR_THEME = "catppuccin-mocha-mauve-cursors";
        XCURSOR_SIZE = "24";
      };

      environment.etc."X11/Xresources".text = ''
        Xcursor.theme: catppuccin-mocha-mauve-cursors
        Xcursor.size: 24
      '';

      environment.etc."gtk-2.0/gtkrc".text = ''
        gtk-cursor-theme-name="catppuccin-mocha-mauve-cursors"
        gtk-cursor-theme-size=24
      '';

      environment.etc."xdg/gtk-3.0/settings.ini".text = ''
        [Settings]
        gtk-cursor-theme-name=catppuccin-mocha-mauve-cursors
        gtk-cursor-theme-size=24
      '';

      environment.etc."xdg/gtk-4.0/settings.ini".text = ''
        [Settings]
        gtk-cursor-theme-name=catppuccin-mocha-mauve-cursors
        gtk-cursor-theme-size=24
      '';

      # home-manager wrote these into the user's home; do the same with
      # systemd-tmpfiles so GTK/X11 apps see the cursor theme.
      systemd.tmpfiles.rules = [
        "d /home/rez/.config 0755 rez users -"
        "d /home/rez/.config/gtk-3.0 0700 rez users -"
        "d /home/rez/.config/gtk-4.0 0700 rez users -"
        "L+ /home/rez/.Xresources - - - - /etc/X11/Xresources"
        "L+ /home/rez/.gtkrc-2.0 - - - - /etc/gtk-2.0/gtkrc"
        "L+ /home/rez/.config/gtk-3.0/settings.ini - - - - /etc/xdg/gtk-3.0/settings.ini"
        "L+ /home/rez/.config/gtk-4.0/settings.ini - - - - /etc/xdg/gtk-4.0/settings.ini"
      ];
    };
}
