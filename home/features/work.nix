{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.features.work;
in
{
  options.features.work.enable = mkEnableOption "work apps";

  config = mkIf cfg.enable (mkMerge [
    {
      home.packages = [
        pkgs.openconnect
        pkgs.lens
      ];
      # The host's agenix secrets put work scripts here.
      home.sessionPath = [ "$HOME/.local/bin" ];
    }
    (mkIf pkgs.stdenv.hostPlatform.isLinux {
      home.packages = [ pkgs.remmina ];
    })
    (mkIf pkgs.stdenv.hostPlatform.isDarwin {
      features.macos.casks = [
        "windows-app"
        "microsoft-outlook"
      ];
    })
  ]);
}
