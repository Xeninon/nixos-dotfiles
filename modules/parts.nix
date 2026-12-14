{ ... }:
{
  # Every flake-parts module in ./modules is imported by import-tree; this one
  # just tells flake-parts which system we build for.
  systems = [ "x86_64-linux" ];
}
