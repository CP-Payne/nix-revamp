# iOS device tools: one system service (usbmuxd) plus user-level tools.
{ config, lib, pkgs, ... }:
let
  cfg  = config.mwr.tools.ios;
  user = config.mwr.user.name;
in
{
  options.mwr.tools.ios.enable = lib.mkEnableOption "iOS device tools";

  config = lib.mkIf cfg.enable {
    services.usbmuxd.enable = true; # system: talks to iOS devices over USB

    home-manager.users.${user}.home.packages = with pkgs; [
      libimobiledevice
      ideviceinstaller
      ifuse
    ];
  };
}
