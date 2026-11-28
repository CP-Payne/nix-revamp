# ============================================================================
#  machine.nix: THE file you edit.
#
#  Read it top to bottom: hardware, host, your own modules, user, profile,
#  flags, extras. Browse modules/ to see every available mwr.* option.
#
#  After any change:  git add -A && sudo nixos-rebuild switch --flake .#mwr
# ============================================================================
{ config, pkgs, ... }:
{
  imports = [
    # Copied from /etc/nixos/hardware-configuration.nix on THIS machine.
    ./hardware-configuration.nix

    # 1. Host: pick ONE
    ./hosts/virtualbox
    # ./hosts/laptop

    # 2. Your own modules (see custom/example.nix): add a line, rebuild, done
    # ./custom/example.nix
  ];

  # 3. Who you are
  mwr.user.name = "charles";
  mwr.user.description = "Charles";
  # Only used when the account is first created; change it with `passwd`.
  # mwr.user.initialPassword = "changeme";

  # 4. Profile
  mwr.profiles.mobile.enable = true;

  # 5. Desktop: one or both (both = choose the session at the login screen)
  mwr.desktop.kde.enable = true;
  # mwr.desktop.i3.enable = true;

  # 6. Fine-tune: turn individual tools on or off
  # mwr.tools.ios.enable = false;
  # mwr.tools.android-emulator.enable = true;

  # 7. One-off extras that don't need a module
  environment.systemPackages = with pkgs; [
    # system level (needs root / for every user)
  ];
  home-manager.users.${config.mwr.user.name}.home.packages = with pkgs; [
    # your user only (the default place for tools)
  ];

  # 8. Machine specifics: copy from your generated /etc/nixos/configuration.nix
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  system.stateVersion = "26.05"; # set at install time; never change it
}
