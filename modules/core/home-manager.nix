# Shared Home Manager settings. Home Manager itself is imported in flake.nix.
{ config, lib, ... }:
let
  user = config.my.user.name;
in
{
  # my.home: Home Manager config for the primary user, written as ONE block in
  # machine.nix (my.home = { home.packages = ...; programs.x = ...; }).
  # Modules keep using home-manager.users.${user} directly; both merge.
  options.my.home = lib.mkOption {
    type = lib.types.deferredModule;
    default = { };
    description = "Home Manager configuration for the primary user (set in machine.nix).";
  };

  config.home-manager = {
    useGlobalPkgs = true;              # same pinned nixpkgs (and allowUnfree) as the system
    useUserPackages = true;            # install to /etc/profiles/per-user/<name>
    backupFileExtension = "hm-backup"; # rename clashing dotfiles instead of failing

    users.${user} = {
      imports = [ config.my.home ];
      home.stateVersion = lib.mkDefault config.system.stateVersion;
    };
  };
}
