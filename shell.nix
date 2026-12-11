{ pkgs ? import <nixpkgs> { }, inputs, ... }:


let

  flakes = builtins.mapAttrs (key: value: 
    value.packages.${pkgs.stdenv.hostPlatform.system}.default
  ) inputs;

  build_packages = with pkgs; [
    python314Packages.fonttools
    coreutils
    gnused
  ];

  dev_packages = [
    pkgs.julia-mono
    flakes.iosevka-custom
  ];

in
pkgs.mkShell {
  packages = build_packages ++ dev_packages;
  shellHook = ''
    cd tests/input
    ln -s ${pkgs.julia-mono}/share/fonts/truetype JuliaMono
    ln -s ${flakes.iosevka-custom}/share/fonts/truetype Iosevka
    cd -
    export PS1="(dev-shell) $PS1"
  '';
}
