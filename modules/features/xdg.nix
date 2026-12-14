{ ... }:
{
  # System-level replacement for home-manager's xdg.userDirs. The store files
  # are exposed in ~/.config via systemd-tmpfiles symlinks below.
  flake.nixosModules.xdg = {
    environment.etc."xdg/user-dirs.dirs".text = ''
      XDG_DESKTOP_DIR="/home/rez/Desktop"
      XDG_DOCUMENTS_DIR="/home/rez/Documents"
      XDG_DOWNLOAD_DIR="/home/rez/Downloads"
      XDG_MUSIC_DIR="/home/rez/Music"
      XDG_PICTURES_DIR="$HOME/images"
      XDG_PUBLICSHARE_DIR="/home/rez/Public"
      XDG_TEMPLATES_DIR="/home/rez/Templates"
      XDG_VIDEOS_DIR="/home/rez/Videos"
    '';

    # Same thing home-manager writes so xdg-user-dirs-update leaves the
    # custom Pictures dir alone.
    environment.etc."xdg/user-dirs.conf".text = "enabled=False";

    systemd.tmpfiles.rules = [
      "d /home/rez/.config 0755 rez users -"
      "L+ /home/rez/.config/user-dirs.dirs - - - - /etc/xdg/user-dirs.dirs"
      "L+ /home/rez/.config/user-dirs.conf - - - - /etc/xdg/user-dirs.conf"
      "d /home/rez/Desktop 0755 rez users -"
      "d /home/rez/Documents 0755 rez users -"
      "d /home/rez/Downloads 0755 rez users -"
      "d /home/rez/Music 0755 rez users -"
      "d /home/rez/Public 0755 rez users -"
      "d /home/rez/Templates 0755 rez users -"
      "d /home/rez/Videos 0755 rez users -"
      "d /home/rez/images 0755 rez users -"
    ];
  };
}
