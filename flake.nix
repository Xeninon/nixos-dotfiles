{
  description = "Dendritic NixOS configuration for teal";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-26.05";

    # flake-parts gives us the dendritic module framework. import-tree imports
    # every .nix file under ./modules automatically.
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    import-tree.url = "github:denful/import-tree";

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia/legacy-v4";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    opencode.url = "github:anomalyco/opencode";

    impermanence = {
      url = "github:nix-community/impermanence";
      flake = false;
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
