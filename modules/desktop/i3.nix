# i3 on X11. On its own, NixOS uses LightDM as the login screen. Alongside KDE,
# SDDM is used and i3 appears as a session choice.
{ config, lib, pkgs, ... }:
let
  cfg  = config.mwr.desktop.i3;
  user = config.mwr.user.name;
in
{
  options.mwr.desktop.i3.enable = lib.mkEnableOption "i3 window manager";

  config = lib.mkIf cfg.enable {
    services.xserver.enable = true;
    services.xserver.windowManager.i3.enable = true; # includes dmenu, i3status, i3lock

    # i3's default config opens a terminal with $mod+Enter; make sure one exists.
    home-manager.users.${user}.home.packages = with pkgs; [ alacritty ];

    mwr.desktop.audio.enable = lib.mkDefault true;
  };
}
