# Android Studio + emulator. Several GB, and needs KVM; inside VirtualBox it
# only works with nested virtualisation. Off unless switched on explicitly.
{ config, lib, pkgs, ... }:
let
  cfg  = config.mwr.tools.android-emulator;
  user = config.mwr.user.name;
in
{
  options.mwr.tools.android-emulator.enable =
    lib.mkEnableOption "Android Studio and the emulator";

  config = lib.mkIf cfg.enable {
    nixpkgs.config.android_sdk.accept_license = true;

    users.users.${user}.extraGroups = [ "kvm" ]; # system: hardware acceleration

    home-manager.users.${user}.home.packages = [ pkgs.android-studio ];
  };
}
