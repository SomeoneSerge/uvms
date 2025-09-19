let
  pkgs = import <nixpkgs> { };
  inherit (pkgs) lib;
  dirToAttrs = import ./lib/dirToAttrs.nix { inherit lib; };
in
{
  examples =
    dirToAttrs ./examples
      [
        (
          path: fname: _:
          lib.strings.removeSuffix ".nix" fname
        )
      ]
      (
        name: fpath: _:
        import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ fpath ]; }
      );
  pkgs = pkgs.callPackage ./pkgs { };
}
