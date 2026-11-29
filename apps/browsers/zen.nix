{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  shared = import ./shared.nix;
in
{
  imports = [
    inputs.zen-browser.homeModules.beta
  ];

  programs.zen-browser = {
    enable = true;
    package = lib.mkIf pkgs.stdenv.isDarwin null;

    inherit (shared) policies;

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;

      inherit (shared) search;

      settings = shared.settings // {
        # Layout: sidebar + top toolbar (disable single-toolbar mode)
        "zen.view.use-single-toolbar" = false;
        # Vertical tabs: hide "New Tab" button on the tab list
        "zen.tabs.show-newtab-vertical" = false;
      };

      # `accel` maps to Cmd on macOS and Ctrl on Linux
      keyboardShortcuts = [
        {
          id = "zen-workspace-forward";
          key = "e";
          modifiers = {
            accel = true;
            alt = true;
          };
        }
        {
          id = "zen-workspace-backward";
          key = "q";
          modifiers = {
            accel = true;
            alt = true;
          };
        }
        {
          id = "zen-compact-mode-toggle";
          key = "c";
          modifiers = {
            accel = true;
            alt = true;
          };
        }
      ];

      # Zen Mods (UUIDs from https://zen-browser.app/mods)
      mods = [
        "cb5efa80-f1e1-43ce-8c0b-fece8462d225" # Container Halo
      ];
    };
  };

  xdg.mimeApps = lib.mkIf pkgs.stdenv.isLinux {
    enable = true;
    defaultApplications = {
      "text/html" = "zen-beta.desktop";
      "x-scheme-handler/http" = "zen-beta.desktop";
      "x-scheme-handler/https" = "zen-beta.desktop";
      "x-scheme-handler/about" = "zen-beta.desktop";
      "x-scheme-handler/unknown" = "zen-beta.desktop";
    };
  };

  home.sessionVariables = lib.mkIf pkgs.stdenv.isLinux {
    BROWSER = "zen-beta";
  };
}
