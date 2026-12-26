{ pkgs, ... }: {
  nix-homebrew = {
    enable = true;
    enableRosetta = true;
  };

  homebrew = {
    enable = true;
    brews = [ "mas" "python@3.11" "python@3.12" "python@3.13" ];
    casks = [
      # ----- General -----
      "visual-studio-code"
      "raycast"
      "firefox"
      "google-chrome"
      "font-fantasque-sans-mono-nerd-font"
      "postman"
      "orbstack"
    ];
    masApps = { };
    onActivation.autoUpdate = false;
    onActivation.upgrade = true;
    onActivation.cleanup = "zap";
  };
}
