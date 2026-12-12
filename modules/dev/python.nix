{ config, lib, pkgs, ... }:
let
  cfg  = config.my.dev.python;
  user = config.my.user.name;
in
{
  options.my.dev.python.enable = lib.mkEnableOption "Python 3 and pipx";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.home.packages = with pkgs; [
      python3
      pipx
    ];
  };
}
