{
  lib,
  pkgs,
  ...
}:

{
  programs.google-chrome = {
    enable = true;
    package = lib.mkIf pkgs.stdenv.isDarwin null;
    commandLineArgs = lib.mkIf pkgs.stdenv.isLinux [
      "--enable-features=UseOzonePlatform"
      "--ozone-platform=wayland"
    ];
  };
}
