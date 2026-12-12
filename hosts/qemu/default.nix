# Host: a VM on QEMU/KVM (virt-manager) with SPICE. Pick it in machine.nix.
{ config, lib, pkgs, ... }:
let
  user = config.my.user.name;
in
{
  networking.hostName = lib.mkDefault "nixos-qemu";

  # Guest agent (shutdown, time sync, etc. from the host)
  services.qemuGuest.enable = true;

  # SPICE: clipboard sharing and automatic display resizing
  services.spice-vdagentd.enable = true;
  systemd.user.services.spice-vdagent = {
    description = "Spice guest session agent";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session-pre.target" ];
    partOf = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagent -x";
      Restart = "always";
      RestartSec = 5;
    };
  };

  # Shared folder via virtiofs. Team convention: in virt-manager, set the
  # filesystem's "Target path" to `linux-shares`. Mounted on first access, so a
  # missing share never blocks boot or rebuilds.
  fileSystems."/home/${user}/Shared" = {
    device = "linux-shares";
    fsType = "virtiofs";
    options = [ "nofail" "x-systemd.automount" "noauto" ];
  };
}
