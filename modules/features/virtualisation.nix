{ ... }:
{
  flake.nixosModules.virtualisation = {
    virtualisation.docker.enable = true;
    networking.firewall.trustedInterfaces = [ "docker0" ];
  };
}
