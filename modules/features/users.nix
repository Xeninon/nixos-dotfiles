{ ... }:
{
  flake.nixosModules.users =
    { pkgs, ... }:
    {
      users.users.rez = {
        isNormalUser = true;
        home = "/home/rez";
        extraGroups = [
          "wheel"
          "dialout"
          "docker"
        ];
        packages = with pkgs; [
          protonup-ng
          tree
        ];
      };
    };
}
