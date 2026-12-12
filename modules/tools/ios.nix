# iOS device tools: one system service (usbmuxd) plus user-level tools.
{ config, lib, pkgs, ... }:
let
  cfg  = config.my.tools.ios;
  user = config.my.user.name;
in
{
  options.my.tools.ios.enable = lib.mkEnableOption "iOS device tools";

  config = lib.mkIf cfg.enable {
    services.usbmuxd.enable = true; # system: talks to iOS devices over USB

    home-manager.users.${user}.home.packages = with pkgs; [
      libimobiledevice
      ideviceinstaller
      ifuse
    ];
  };
}
