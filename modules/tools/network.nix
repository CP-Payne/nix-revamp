# Networking and capture tools, shared by the mobile profile and future
# testing profiles (NetSec, CTF). Can also be switched on without a profile.
{ config, lib, pkgs, ... }:
let
  cfg  = config.my.tools.network;
  user = config.my.user.name;
in
{
  options.my.tools.network.enable = lib.mkEnableOption "networking and capture tools";

  config = lib.mkIf cfg.enable {
    # Wireshark (includes tshark): the NixOS option grants capture permissions
    # to the "wireshark" group. Log out and back in after the first rebuild.
    programs.wireshark = {
      enable = true;
      package = pkgs.wireshark;
    };
    users.users.${user}.extraGroups = [ "wireshark" ];

    # System level: tools usually run with sudo, so sudo always finds them.
    environment.systemPackages = with pkgs; [
      nmap
      tcpdump
      openvpn
      wireguard-tools
    ];

    # User level: everything else.
    home-manager.users.${user}.home.packages = with pkgs; [
      socat
      netcat
      proxychains-ng
    ];
  };
}
