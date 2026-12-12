# Android assessment tools. User level only: since systemd 258, adb/fastboot
# device access is handled by a built-in udev rule, so no system config needed.
{ config, lib, pkgs, ... }:
let
  cfg  = config.my.tools.android;
  user = config.my.user.name;
in
{
  options.my.tools.android.enable = lib.mkEnableOption "Android assessment tools";

  config = lib.mkIf cfg.enable {
    # Accepts Google's Android SDK licence (needed by SDK-derived packages such
    # as apksigner) for anyone who enables this module.
    nixpkgs.config.android_sdk.accept_license = true;

    home-manager.users.${user} = {
      # Java 17 as the user's default JDK: java, keytool, jarsigner on PATH and
      # JAVA_HOME set. (Burp, jadx and apktool bundle their own runtimes.)
      programs.java = {
        enable = true;
        package = lib.mkDefault pkgs.jdk17; # override in machine.nix (my.home) for another version
      };

      home.packages = with pkgs; [
        android-tools   # adb, fastboot
        jadx
        apktool
        apksigner
        frida-tools     # frida-server on the device must match this version
        objection
        scrcpy
        aapt            # inspect APK manifests/resources
        bytecode-viewer # Java/Android decompiler front-end
      ];
    };
  };
}
