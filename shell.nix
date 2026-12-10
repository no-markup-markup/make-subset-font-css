{ pkgs ? import <nixpkgs> { }, ... }:

let

  plan = builtins.readFile ./tests/input/private-build-plans.toml;

  iosevka-custom =
    pkgs.iosevka.override {
      set = "Custom";
      privateBuildPlan = "${plan}"; 
    };

  build_packages = with pkgs; [
    python314Packages.fonttools
    coreutils
    gnused
  ];

  dev_packages = [
    pkgs.julia-mono
    iosevka-custom
  ];
in
pkgs.mkShell {
  packages = build_packages ++ dev_packages;
  shellHook = ''
    cd tests/input
    ln -s ${pkgs.julia-mono}/share/fonts/truetype JuliaMono
    ln -s ${iosevka-custom}/share/fonts/truetype Iosevka
    cd -
    export PS1="(dev-shell) $PS1"
  '';
}
