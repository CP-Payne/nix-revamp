# Intercepting proxies, shared by the mobile (and later web) profiles.
{ config, lib, pkgs, ... }:
let
  cfg  = config.mwr.tools.intercept;
  user = config.mwr.user.name;
in
{
  options.mwr.tools.intercept.enable =
    lib.mkEnableOption "intercepting proxies (Burp Suite, mitmproxy)";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.home.packages = with pkgs; [
      burpsuite # Community edition (unfree)
      mitmproxy
    ];
  };
}
