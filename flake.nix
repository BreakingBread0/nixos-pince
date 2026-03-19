{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      pincePackage = pkgs.callPackage ./package.nix {};
    in
    {
      packages.x86_64-linux.pince = pkgs.writeScriptBin "pince" "exec sudo -E ${pkgs.lib.getExe pincePackage}";
    };
}
