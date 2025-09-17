{
  imports = builtins.concatMap (name: if name == "all.nix" then [ ] else [ (./. + "/${name}") ]) (
    builtins.attrNames (builtins.readDir ./.)
  );
}
