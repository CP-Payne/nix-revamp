# Always on, for every machine. Values wrapped in lib.mkDefault are sensible
# defaults that machine.nix can override by simply setting them.
{ lib, pkgs, ... }:
{
  imports = [
    ./user.nix
    ./home-manager.nix
    ./fonts.nix
  ];

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
  };
  nix.gc = {
    automatic = lib.mkDefault true;
    dates = lib.mkDefault "weekly";
    options = lib.mkDefault "--delete-older-than 14d";
  };

  nixpkgs.config.allowUnfree = true;

  time.timeZone = lib.mkDefault "Africa/Johannesburg";
  i18n.defaultLocale = lib.mkDefault "en_ZA.UTF-8";
  services.xserver.xkb.layout = lib.mkDefault "za";

  networking.networkmanager.enable = true;

  # Keep the system level minimal: tools belong in the user's profile.
  environment.defaultPackages = [ ]; # drop NixOS's extras (nano, perl, rsync, strace)
  environment.systemPackages = with pkgs; [
    vim
    curl
    wget
    git

    # General utilities every machine should have
    rsync
    openssl
    whois
    dnsutils # dig, nslookup
    file
    tree
    zip
    unzip
    ripgrep
  ];
}
