# Shared Home Manager settings. Home Manager itself is imported in flake.nix.
{ config, lib, ... }:
let
  user = config.mwr.user.name;
in
{
  home-manager = {
    useGlobalPkgs = true;           # same pinned nixpkgs (and allowUnfree) as the system
    useUserPackages = true;         # install to /etc/profiles/per-user/<name>
    backupFileExtension = "hm-backup"; # rename clashing dotfiles instead of failing

    users.${user}.home.stateVersion = lib.mkDefault config.system.stateVersion;
  };
}
