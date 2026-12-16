{ inputs, ... }:
{
  # tmpfs root with a persistent ext4 partition at /persist (see
  # hosts/teal/hardware.nix). Everything not listed here is wiped on reboot.
  flake.nixosModules.ephemeral =
    { ... }:
    {
      imports = [ (import "${inputs.impermanence}/nixos.nix") ];

      # /etc/shadow lives on the tmpfs root, so keep rez's password hash in a
      # file on persistent storage instead. On the first boot the hash is
      # extracted from the old root's shadow (now at /persist/etc/shadow);
      # afterwards edit /persist/etc/shadow-rez (e.g. with mkpasswd) to change
      # the password.
      users.users.rez.hashedPasswordFile = "/persist/etc/shadow-rez";

      system.activationScripts.rez-password-hash.text = ''
        (
          umask 077
          if [ ! -s /persist/etc/shadow-rez ] && [ -r /persist/etc/shadow ]; then
            hash="$(grep '^rez:' /persist/etc/shadow | cut -d: -f2 || true)"
            if [ -n "$hash" ] && [ "$hash" != "!" ] && [ "$hash" != "*" ]; then
              printf '%s\n' "$hash" > /persist/etc/shadow-rez
            fi
          fi
        )
      '';
      system.activationScripts.users.deps = [ "rez-password-hash" ];

      environment.persistence."/persist" = {
        hideMounts = true;

        directories = [
          # Whole home and root homes: user data, dotfiles repo, Steam, etc.
          "/home"
          "/root"
          "/opt"

          # System state that should survive reboots.
          "/var/log"
          "/var/lib/nixos" # stable uid/gid allocation
          "/var/lib/systemd" # random seed, backlight, timers
          "/var/lib/NetworkManager" # leases and NM state
          "/var/lib/bluetooth" # paired devices
          "/var/lib/docker" # images, containers, volumes
          "/var/lib/upower" # battery history
          "/var/lib/power-profiles-daemon"
          "/var/lib/lastlog" # login records
          "/etc/NetworkManager/system-connections" # saved Wi-Fi networks
        ];

        files = [ "/etc/machine-id" ];
      };
    };
}
