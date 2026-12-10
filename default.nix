{ pkgs ? import <nixpkgs> { }, ... }:
pkgs.stdenv.mkDerivation {
  pname = "make-subset-font-css";
  version = "1";
  buildInputs = with pkgs; [
    python314Packages.fonttools
    coreutils
    gnused
  ];
  src = ./.;
  buildPhase = ''
    make bin
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp bin/* $out/bin/
  '';
}
