# Example custom module. Custom modules have no on/off switch: importing the
# file in machine.nix IS switching it on.
#
# Copy this file, rename it (e.g. custom/doom.nix), then add it to the
# imports list in machine.nix. Remember `git add` before rebuilding.
{ config, pkgs, ... }:
let
  user = config.mwr.user.name;
in
{
  # System level: only for things that need root (services, groups, fonts...)
  # fonts.packages = with pkgs; [ nerd-fonts.jetbrains-mono ];

  # User level: packages, programs and config files for your account
  home-manager.users.${user} = {
    home.packages = with pkgs; [ htop ];

    # Config files kept in the repo next to this module:
    # xdg.configFile."myapp".source = ./myapp-config;
  };
}
