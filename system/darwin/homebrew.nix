{ ... }:

{
  homebrew = {
    enable = true;
    brews = [
      "mermaid-cli"
    ];
    casks = [
      "antigravity-cli"
      "claude-code"
      "firefox"
      "font-sf-pro"
      "google-chrome"
      "handbrake-app"
      "megasync"
      "slack"
      "vorssaint"
      "zalo"
      "zen"
    ];
    onActivation.cleanup = "zap";
  };
}
