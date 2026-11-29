let
  mkExtensionSettings = builtins.mapAttrs (_: slug: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    installation_mode = "force_installed";
  });
in
{
  search = {
    force = true;
    default = "google";
    privateDefault = "google";
  };

  settings = {
    # Don't sync passwords (1Password handles them) or prefs (Nix manages them)
    "services.sync.engine.passwords" = false;
    "services.sync.engine.prefs" = false;
  };

  policies = {
    DisableTelemetry = true;
    DisablePocket = true;

    # Use 1Password instead of the built-in password manager
    PasswordManagerEnabled = false;
    OfferToSaveLogins = false;
    AutofillCreditCardEnabled = false;

    # Format: "<gecko-id>" = "<slug>";
    # - <slug>: from https://addons.mozilla.org/en-US/firefox/addon/<slug>/
    # - <gecko-id>:
    #     curl -s "https://addons.mozilla.org/api/v5/addons/addon/<slug>/" | jq -r .guid
    #   or copy "Extension ID" from about:debugging#/runtime/this-firefox
    ExtensionSettings = mkExtensionSettings {
      "{d634138d-c276-4fc8-924b-40a0ea21d284}" = "1password-x-password-manager";
      "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}" = "styl-us";
    };
  };
}
