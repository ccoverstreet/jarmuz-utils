{
  pkgs,
  lib,
}:
pkgs.stdenv.mkDerivation {
  pname = "number-to-hex";
  version = "0.1.1";
  src = lib.fileset.toSource {
    root = ./.;
    fileset = lib.fileset.unions [
      ./makefile
      ./src
    ];
  };

  buildPhase = ''
    make
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp ./number-to-hex $out/bin/
  '';
}
