# Android assessment tools. User level only: since systemd 258, adb/fastboot
# device access is handled by a built-in udev rule, so no system config needed.
{ config, lib, pkgs, ... }:
let
  cfg  = config.mwr.tools.android;
  user = config.mwr.user.name;
in
{
  options.mwr.tools.android.enable = lib.mkEnableOption "Android assessment tools";

  config = lib.mkIf cfg.enable {
    # Accepts Google's Android SDK licence (needed by SDK-derived packages such
    # as apksigner) for anyone who enables this module.
    nixpkgs.config.android_sdk.accept_license = true;

    home-manager.users.${user}.home.packages = with pkgs; [
      android-tools # adb, fastboot
      jadx
      apktool
      apksigner
      frida-tools   # frida-server on the device must match this version
      objection
      scrcpy
    ];
  };
}
