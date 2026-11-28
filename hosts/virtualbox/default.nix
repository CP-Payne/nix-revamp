# Host: a VM running on a hypervisor (VirtualBox). Pick it in machine.nix.
{ lib, ... }:
{
  networking.hostName = lib.mkDefault "mwr-vbox";

  virtualisation.virtualbox.guest.enable = true;
  virtualisation.virtualbox.guest.dragAndDrop = true;
}
