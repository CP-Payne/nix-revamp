# Intercepting proxies, shared by the mobile (and later web) profiles.
{ config, lib, pkgs, ... }:
let
  cfg  = config.my.tools.intercept;
  user = config.my.user.name;
in
{
  options.my.tools.intercept.enable =
    lib.mkEnableOption "intercepting proxies (Burp Suite, mitmproxy)";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.home.packages = with pkgs; [
      burpsuite # Community edition (unfree)
      mitmproxy
    ];
  };
}
