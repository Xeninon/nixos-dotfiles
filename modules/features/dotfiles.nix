{ ... }:
{
  # System-level replacement for home-manager's xdg.configFile out-of-store
  # symlinks. Point these at ~/nixos-dotfiles/config instead if you would
  # rather keep editing the originals.
  flake.nixosModules.dotfiles =
    { config, ... }:
    let
      home = config.users.users.rez.home;
      dotfiles = "/home/rez/nixos-dotfiles/config";
    in
    {
      systemd.tmpfiles.rules = [
        "d ${home}/.config 0755 rez users -"
        "L+ ${home}/.config/wireplumber - - - - ${dotfiles}/wireplumber"
        "L+ ${home}/.config/niri - - - - ${dotfiles}/niri"
        "L+ ${home}/.config/noctalia - - - - ${dotfiles}/noctalia"
        "L+ ${home}/.config/foot - - - - ${dotfiles}/foot"
        "L+ ${home}/.config/nvim - - - - ${dotfiles}/nvim"
      ];
    };
}
