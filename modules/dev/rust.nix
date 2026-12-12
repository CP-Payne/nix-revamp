{ config, lib, pkgs, ... }:
let
  cfg  = config.my.dev.rust;
  user = config.my.user.name;
in
{
  options.my.dev.rust.enable = lib.mkEnableOption "Rust toolchain";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.home.packages = with pkgs; [
      rustc
      cargo
      rustfmt
      clippy
      rust-analyzer
    ];
  };
}
