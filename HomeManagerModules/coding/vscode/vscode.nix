{ pkgs, lib, config, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
  # On macOS VS Code comes from the Homebrew cask (DarwinModules/homebrew.nix)
  code =
    if isDarwin then "/opt/homebrew/bin/code" else "${pkgs.vscode}/bin/code";
in {
  options = {
    core-packages.vscode.enable =
      lib.mkEnableOption "enable vscode";
  };

  config = lib.mkIf config.core-packages.vscode.enable {
    programs.vscode.enable = !isDarwin;
    home.activation.vscode = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      ${pkgs.curl}/bin/curl -fsSL https://github.com/Stephen-Hallett/dotfiles/releases/latest/download/vscode-config.vsix -o /tmp/vscode-config.vsix
      ${code} --install-extension /tmp/vscode-config.vsix
    '';
  };
}
