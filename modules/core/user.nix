# The primary login account. Other modules read config.mwr.user.name to know
# whose Home Manager profile to install tools into.
{ config, lib, ... }:
let
  cfg = config.mwr.user;
in
{
  options.mwr.user = {
    name = lib.mkOption {
      type = lib.types.str;
      default = "tester";
      description = "Primary login account on this machine.";
    };

    description = lib.mkOption {
      type = lib.types.str;
      default = cfg.name;
      description = "Display name, shown on the login screen.";
    };

    initialPassword = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "Password set only when the account is first created.";
    };
  };

  config.users.users.${cfg.name} = {
    isNormalUser = true;
    description = cfg.description;
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = cfg.initialPassword;
  };
}
