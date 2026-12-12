# Default fonts for every machine. The monospace default uses mkDefault, so
# machine.nix can set a different one; extra font packages simply add to the list.
{ lib, pkgs, ... }:
{
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  fonts.fontconfig.defaultFonts.monospace = lib.mkDefault [ "JetBrainsMono Nerd Font" ];
}
