# WireGuard VPN from a .conf file you were given (wg-quick format).
#
# Secrets never go in this repo or the Nix store: the config only holds the
# PATH to the file, which is read when the tunnel starts. Install the file
# root-only on the machine:
#
#   sudo install -D -m 600 -o root -g root wg0.conf /etc/wireguard/wg0.conf
#   rm wg0.conf            # remove the copy you transferred
#
# Then:  sudo systemctl start wg-quick-wg0   (stop / status the same way)
{ config, lib, pkgs, ... }:
let
  cfg = config.my.tools.wireguard;
in
{
  options.my.tools.wireguard = {
    enable = lib.mkEnableOption "WireGuard VPN from a config file on this machine";

    interface = lib.mkOption {
      type = lib.types.str;
      default = "wg0";
      description = "Interface name; the service is wg-quick-<interface>.";
    };

    # A string, not a path type: a Nix path would be copied into the
    # world-readable Nix store, which is exactly what we must avoid.
    configFile = lib.mkOption {
      type = lib.types.str;
      default = "/etc/wireguard/${cfg.interface}.conf";
      description = "Root-only wg-quick config file on this machine (never in git).";
    };

    autostart = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Connect at boot. Off by default: start it when you need it.";
    };
  };

  config = lib.mkIf cfg.enable {
    networking.wg-quick.interfaces.${cfg.interface} = {
      configFile = cfg.configFile;
      autostart = cfg.autostart;
    };

    # If the file hasn't been copied over yet, skip the service quietly
    # instead of failing (e.g. at boot with autostart on).
    systemd.services."wg-quick-${cfg.interface}".unitConfig.ConditionPathExists =
      cfg.configFile;

    # Full-tunnel configs (AllowedIPs = 0.0.0.0/0) otherwise get their return
    # traffic dropped by the NixOS firewall's strict reverse-path check.
    networking.firewall.checkReversePath = lib.mkDefault "loose";

    environment.systemPackages = [ pkgs.wireguard-tools ]; # wg, wg-quick
  };
}
