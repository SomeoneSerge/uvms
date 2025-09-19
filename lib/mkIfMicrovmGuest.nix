{
  lib,
  options,
  config,
}:
def:
lib.optionalAttrs (options ? "microvm"."guest"."enable") (lib.mkIf config.microvm.guest.enable def)
