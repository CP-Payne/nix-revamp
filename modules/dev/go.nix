{ config, lib, pkgs, ... }:
let
  cfg  = config.my.dev.go;
  user = config.my.user.name;
in
{
  options.my.dev.go.enable = lib.mkEnableOption "Go toolchain";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.home.packages = with pkgs; [
      go
      gopls
      golangci-lint
      delve
    ];
  };
}
