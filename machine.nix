# ============================================================================
#  machine.nix: THE file you edit.
#
#  Read it top to bottom: hardware, host, your own modules, user, profile,
#  flags, extras. Browse modules/ to see every available my.* option.
#
#  After any change:  git add -A && sudo nixos-rebuild switch --flake .#nixos
# ============================================================================
{ config, pkgs, ... }:
{
  imports = [
    # Copied from /etc/nixos/hardware-configuration.nix on THIS machine.
    ./hardware-configuration.nix

    # 1. Host: pick ONE
    ./hosts/virtualbox
    # ./hosts/qemu
    # ./hosts/laptop

    # 2. Your own modules (see custom/example.nix): add a line, rebuild, done
    ./custom/shell.nix
    # ./custom/example.nix
  ];

  # 3. Who you are
  my.user.name = "charles";
  my.user.description = "Charles";
  # Only used when the account is first created; change it with `passwd`.
  # my.user.initialPassword = "changeme";

  # 4. Profile
  my.profiles.mobile.enable = true;

  # 5. Desktop: KDE or GNOME, optionally plus i3 (choose the session at login)
  my.desktop.kde.enable = true;
  # my.desktop.i3.enable = true;
  # my.desktop.gnome.enable = true;   # not together with KDE

  # Monospace font: JetBrains Mono Nerd Font is the default (modules/core/fonts.nix).
  # Uncomment both lines below to use a different font instead; the default
  # JetBrains font then won't be used as the monospace font.
  # fonts.packages = with pkgs; [ nerd-fonts.fira-code ];
  # fonts.fontconfig.defaultFonts.monospace = [ "FiraCode Nerd Font" ];

  # 6. Fine-tune: turn individual tools on or off
  # my.tools.ios.enable = false;
  # my.tools.android-emulator.enable = true;
  # my.tools.wireguard.enable = false;  # on with the mobile profile; reads /etc/wireguard/mobile.conf

  # 7. One-off extras that don't need a module
  environment.systemPackages = with pkgs; [
    # system level (needs root / for every user)
  ];
  home-manager.users.${config.my.user.name}.home.packages = with pkgs; [
    # your user only (the default place for tools)
  ];


  # Printing
  #services.printing.enable = true;

  # 8. Machine specifics: copy from your generated /etc/nixos/configuration.nix
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  system.stateVersion = "26.05"; # set at install time; never change it
}
