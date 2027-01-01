{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (
      system: pkgs:
      let
        scripts = {
          battery-health = pkgs.callPackage ./battery-health/default.nix { };
          number-to-hex = pkgs.callPackage ./number-to-hex/default.nix { };
          reset-directory-permissions = pkgs.callPackage ./reset-directory-permissions/default.nix { };
          sway-screenshot = pkgs.callPackage ./sway-screenshot/default.nix { };
          weather = pkgs.callPackage ./weather/default.nix { };
        };
      in
      scripts
      // {
        default = pkgs.symlinkJoin {
          name = "all-scripts";

          paths = builtins.attrValues scripts;
        };

      }
    ) inputs.nixpkgs.legacyPackages;
  };
}
