{ pkgs, ... }: {
  nix-homebrew = {
    user = "stephen";
    autoMigrate = true;
  };

  homebrew = {
    brews = [ "postgresql@17" ];
    casks = [
      # ----- General -----
      "zoom"
      # ----- Personal -----
      "jagex"
      "runelite"
      "arduino-ide"
      "nextcloud"
      "moonlight"
      "creality-print"
      "cursor"
    ];
    masApps = {
      "Notability" = 360593530;
      "Xcode" = 497799835;
      "Infuse" = 1136220934;
    };
  };
}
