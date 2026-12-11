{ pkgs ? import <nixpkgs> { }, inputs ? { }, ... }:


let

  iosevka =
    if
      builtins.hasAttr "iosevka-custom" inputs
    then
      inputs.iosevka-custom.packages.${pkgs.stdenv.hostPlatform.system}.default
    else
      pkgs.callPackage (pkgs.fetchgit {
        url = "https://github.com/ericjohannesson/iosevka-custom-fixed-sans-extended";
        hash = "sha256-AiGMsa54Y2zZcsE35ofrnL1ehv/5T6AbYs/+JEKSH30=";
      }) { }
    ;

  build_packages = with pkgs; [
    python314Packages.fonttools
    coreutils
    gnused
  ];

  dev_packages = [
    pkgs.julia-mono
    iosevka
  ];

in
pkgs.mkShell {
  packages = build_packages ++ dev_packages;
  shellHook = ''
    cd tests/input
    ln -s ${pkgs.julia-mono}/share/fonts/truetype JuliaMono
    ln -s ${iosevka}/share/fonts/truetype Iosevka
    cd -
    export PS1="(dev-shell) $PS1"
  '';
}
