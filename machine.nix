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
  # my.tools.reversing.enable = false;  # Ghidra, radare2: on with the mobile profile
  my.tools.docker.enable = true;

  # 7. Development languages
  my.dev.rust.enable = true;
  my.dev.go.enable = true;
  my.dev.python.enable = true;

  # 8. Your apps: editors, terminals, browsers, note taking (personal choice)
  my.apps.wezterm.enable = true; # WezTerm, using the default monospace font
  my.apps.vscode.enable = true;  # VS Code with AI features & telemetry off

  # Everything for your user account (Home Manager), in this one block.
  my.home = {
    # Git identity (used for commits on this machine)
    programs.git = {
      enable = true;
      settings = {
        user.name = "Charles";
        user.email = "charlethical1@gmail.com";
        init.defaultBranch = "main";
      };
    };

    programs.firefox.enable = true;

    # Override the default JDK 17 (from the Android tools) with 21
    # programs.java.package = pkgs.jdk21;

    home.packages = with pkgs; [
      neovim
      ranger
      google-chrome

      # Note taking: Emacs comes from a custom module (e.g. custom/emacs.nix),
      # Obsidian from here. Use either, or both.
      # obsidian

      # One-off extras for your user (the default place for tools)
    ];
  };

  # 9. System-level extras (needs root / for every user)
  environment.systemPackages = with pkgs; [
  ];

  # Printing
  #services.printing.enable = true;

  # 10. Machine specifics: copy from your generated /etc/nixos/configuration.nix
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  system.stateVersion = "26.05"; # set at install time; never change it
}
