{ config, lib, ... }:
let
  cfg = config.mwr.desktop.kde;
in
{
  options.mwr.desktop.kde.enable = lib.mkEnableOption "KDE Plasma 6 desktop";

  config = lib.mkIf cfg.enable {
    services.xserver.enable = true;
    services.displayManager.sddm.enable = true;
    services.desktopManager.plasma6.enable = true;

    mwr.desktop.audio.enable = lib.mkDefault true;
  };
}
