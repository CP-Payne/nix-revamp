# A profile is just a bundle of tool modules. mkDefault means machine.nix can
# still switch any single tool off, e.g. mwr.tools.ios.enable = false;
{ config, lib, ... }:
let
  cfg = config.mwr.profiles.mobile;
in
{
  options.mwr.profiles.mobile.enable = lib.mkEnableOption "mobile assessment profile";

  config = lib.mkIf cfg.enable {
    mwr.tools.android.enable   = lib.mkDefault true;
    mwr.tools.ios.enable       = lib.mkDefault true;
    mwr.tools.intercept.enable = lib.mkDefault true;
    # android-emulator is deliberately not included: enable it per machine.
  };
}
