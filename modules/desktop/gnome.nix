# GNOME (Wayland by default) with GDM as the login screen.
{ config, lib, ... }:
let
  cfg = config.my.desktop.gnome;
in
{
  options.my.desktop.gnome.enable = lib.mkEnableOption "GNOME desktop";

  config = lib.mkIf cfg.enable {
    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    my.desktop.audio.enable = lib.mkDefault true;

    # GNOME and KDE each bring their own login screen and clashing defaults.
    # (GNOME + i3 is fine: i3 shows up as a session in GDM.)
    assertions = [{
      assertion = !config.my.desktop.kde.enable;
      message = "my.desktop.gnome and my.desktop.kde can't both be enabled; pick one in machine.nix.";
    }];
  };
}
