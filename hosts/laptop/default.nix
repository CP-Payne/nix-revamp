# Host: bare metal (e.g. training laptops). Pick it in machine.nix.
{ lib, ... }:
{
  networking.hostName = lib.mkDefault "nixos-laptop";

  hardware.enableRedistributableFirmware = true; # Wi-Fi/GPU firmware blobs
  hardware.bluetooth.enable = lib.mkDefault true;
  services.fwupd.enable = lib.mkDefault true;    # firmware updates
  services.libinput.enable = true;               # touchpad

  # To run VMs on this laptop, add in machine.nix:
  # virtualisation.virtualbox.host.enable = true;
  # users.extraGroups.vboxusers.members = [ config.my.user.name ];
}
