{ ... }:
{
  flake.nixosModules.core =
    { pkgs, ... }:
    {
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      networking.hostName = "teal";
      networking.networkmanager.enable = true;
      networking.firewall.allowedTCPPorts = [ 8899 ];

      time.timeZone = "America/Chicago";

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Run prebuilt dynamically-linked Linux binaries (e.g. PyPI wheels
      # installed with uv, like ruff/ty) that NixOS cannot execute out of the
      # box.
      programs.nix-ld.enable = true;
      programs.nix-ld.libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
        openssl
      ];

      system.stateVersion = "26.05";
    };
}
