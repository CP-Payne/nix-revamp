# Reverse engineering: shared by the mobile profile and future NetSec/CTF ones.
{ config, lib, pkgs, ... }:
let
  cfg  = config.my.tools.reversing;
  user = config.my.user.name;
in
{
  options.my.tools.reversing.enable = lib.mkEnableOption "reverse engineering tools (Ghidra, radare2)";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.home.packages = with pkgs; [
      ghidra
      radare2
    ];
  };
}
