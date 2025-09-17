{
  lib,
  stdenv,
  meson,
  ninja,
}:

stdenv.mkDerivation {
  pname = "ch-proxy";
  version = "0.0.0";
  nativeBuildInputs = [
    meson
    ninja
  ];
  src =
    let
      fs = lib.fileset;
    in
    fs.toSource {
      fileset = fs.unions [
        ./proxy.c
        ./meson.build
      ];
      root = ./.;
    };
}
