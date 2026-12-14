{ inputs, ... }:
{
  flake.nixosModules.packages =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        xwayland
        xwayland-satellite
        xorg-server
        vim
        wget
        inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
        inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      # Formerly home.packages in home.nix. User packages belong to the NixOS
      # user now that home-manager is gone.
      users.users.rez.packages = with pkgs; [
        uv
        inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.default
        python3
        neovim
        ripgrep
        nil
        nixd
        clang-tools
        go_1_27
        gopls
        rustc
        fd
        gnumake
        tree-sitter
        xclip
        lua-language-server
        nixpkgs-fmt
        pyright
        rust-analyzer
        nodejs
        gcc
        git
        foot
        thunar
        gh
        vesktop
        fastfetch
        cargo
        stylua
        black
        isort
        prettierd
        intel-gpu-tools
        btop
        htop
      ];
    };
}
