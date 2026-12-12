# Docker daemon (system service) plus access for the primary user.
# Note: the docker group is effectively root access on this machine.
{ config, lib, ... }:
let
  cfg  = config.my.tools.docker;
  user = config.my.user.name;
in
{
  options.my.tools.docker.enable = lib.mkEnableOption "Docker";

  config = lib.mkIf cfg.enable {
    virtualisation.docker.enable = true;          # system: daemon + docker CLI
    users.users.${user}.extraGroups = [ "docker" ]; # log out and back in after enabling
  };
}
