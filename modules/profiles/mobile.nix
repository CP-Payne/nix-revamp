# A profile is just a bundle of tool modules. mkDefault means machine.nix can
# still switch any single tool off, e.g. my.tools.ios.enable = false;
{ config, lib, ... }:
let
  cfg = config.my.profiles.mobile;
in
{
  options.my.profiles.mobile.enable = lib.mkEnableOption "mobile assessment profile";

  config = lib.mkIf cfg.enable {
    my.tools.android.enable   = lib.mkDefault true;
    my.tools.ios.enable       = lib.mkDefault true;
    my.tools.intercept.enable = lib.mkDefault true;
    my.tools.network.enable   = lib.mkDefault true;
    my.tools.reversing.enable = lib.mkDefault true;

    # MobSec VPN: copy config to
    # /etc/wireguard/mobile.conf; nothing starts until that file exists.
    my.tools.wireguard.enable    = lib.mkDefault true;
    my.tools.wireguard.interface = lib.mkDefault "mobile";
    # android-emulator is deliberately not included: enable it per machine.
  };
}
