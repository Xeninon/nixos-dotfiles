{ ... }:
{
  flake.nixosModules.gaming =
    { lib, pkgs, ... }:
    {
      nixpkgs.config.allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "steam"
          "steam-unwrapped"
        ];

      programs.steam.enable = true;
      programs.gamemode.enable = true;

      environment.sessionVariables = {
        STEAM_EXTRA_COMPAT_TOOLS_PATHS = "\${HOME}/.steam/root/compatibilitytools.d";
      };

      # Same CEF workaround as the original config.
      environment.systemPackages = [
        (pkgs.steam.overrideAttrs (old: {
          postInstall =
            (old.postInstall or "")
            + ''
              wrapProgram $out/bin/steam \
                --add-flags "-cef-disable-gpu"
            '';
        }))
      ];
    };
}
