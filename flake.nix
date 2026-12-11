{
  description = "Make subset font css";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    iosevka-custom = {
      url = "github:ericjohannesson/iosevka-custom-fixed-sans-extended";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: {
    packages = builtins.mapAttrs (system: pkgs: {
      default = pkgs.callPackage ./default.nix { };
    }) inputs.nixpkgs.legacyPackages;

    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.callPackage ./shell.nix { inherit inputs; };
    }) inputs.nixpkgs.legacyPackages;

  };
}
