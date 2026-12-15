# Host: a VM running on a hypervisor (VirtualBox). Pick it in machine.nix.
{ config, lib, pkgs, ... }:
let
  user = config.my.user.name;
in
{
  networking.hostName = lib.mkDefault "nixos-vbox";

  virtualisation.virtualbox.guest.enable = true;
  virtualisation.virtualbox.guest.dragAndDrop = true;

  fileSystems."/mnt/shared" = {
    device = "shared";
    fsType = "vboxsf";
    options = [ "rw" "nofail" "uid=1000" "gid=100" ];
  };

  users.users.${user}.extraGroups = [ "vboxsf" ];

}

