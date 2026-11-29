{
  lib,
  pkgs,
  ...
}:

let
  shared = import ./shared.nix;
in
{
  programs.firefox = {
    enable = true;
    package = lib.mkIf pkgs.stdenv.isDarwin null;

    inherit (shared) policies;

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      inherit (shared) search settings;
    };
  };
}
