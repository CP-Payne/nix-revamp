# WezTerm, using the machine's default monospace font (modules/core/fonts.nix,
# or whatever machine.nix overrides it with).
{ config, lib, ... }:
let
  cfg  = config.my.apps.wezterm;
  user = config.my.user.name;
  mono = builtins.head config.fonts.fontconfig.defaultFonts.monospace;
in
{
  options.my.apps.wezterm.enable = lib.mkEnableOption "WezTerm terminal";

  config = lib.mkIf cfg.enable {
    home-manager.users.${user}.programs.wezterm = {
      enable = true;
      settings = {
        font = lib.generators.mkLuaInline ''wezterm.font("${mono}")'';
        font_size = 11.0;
      };
    };
  };
}
