{ self, inputs, ... }:
{
  # A host is a list of shared feature modules plus its own host-local modules.
  # Each exposes itself as flake.nixosModules.<name>; adding/removing one is a
  # one-line change.
  flake.nixosConfigurations.teal = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };

    modules = [
      self.nixosModules.teal-hardware
      self.nixosModules.core
      self.nixosModules.users
      self.nixosModules.audio
      self.nixosModules.bluetooth
      self.nixosModules.power
      self.nixosModules.desktop
      self.nixosModules.fonts
      self.nixosModules.gaming
      self.nixosModules.virtualisation
      self.nixosModules.packages
      self.nixosModules.shell
      self.nixosModules.cursor
      self.nixosModules.xdg
      self.nixosModules.dotfiles
      self.nixosModules.ephemeral
    ];
  };
}
