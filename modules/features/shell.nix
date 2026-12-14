{ ... }:
{
  # System-level replacement for home.nix's programs.bash + home.sessionPath.
  flake.nixosModules.shell = {
    programs.bash = {
      shellAliases = {
        reze = "echo I love Reze!!!";
        rebuild = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#teal";
        trash = "sudo nix-collect-garbage -d";
      };

      # Equivalent of home.sessionPath = [ "${config.home.homeDirectory}/go/bin" ].
      interactiveShellInit = ''
        case ":$PATH:" in
          *":$HOME/go/bin:"*) ;;
          *) export PATH="$HOME/go/bin:$PATH" ;;
        esac
      '';

      # Equivalent of home.nix's programs.bash.initExtra PS1.
      promptInit = ''
        PS1='\[\e[38;5;98m\]\u@\[\e[38;5;79m\]\h\[\e[38;5;98m\]:\w\[\e[0m\] \[\e[38;5;79m\]\[\e[0m\] '
      '';
    };
  };
}
