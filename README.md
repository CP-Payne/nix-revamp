# nix-revamp

NixOS configuration. One repo, one file to edit: `machine.nix`.

## Quick start

1. Install NixOS normally.
2. Clone this repo, e.g. `git clone <repo> ~/nixos && cd ~/nixos`
3. Copy your machine's hardware config into the repo root:
   `cp /etc/nixos/hardware-configuration.nix .`
4. Edit `machine.nix`: host, username, profile, desktop, bootloader and
   `stateVersion` (copy the last two from `/etc/nixos/configuration.nix`).
5. Stage everything. **Flakes ignore files git doesn't track**, including
   `hardware-configuration.nix`:
   `git add -A`
6. Build and switch:
   `sudo nixos-rebuild switch --flake .#nixos`

To update later: `git pull`, then rebuild.

## Layout

```
flake.nix                    plumbing: never needs editing
machine.nix                  THE file you edit
hardware-configuration.nix   yours: copied from /etc/nixos (not in the repo)

hosts/                       pick ONE in machine.nix
  virtualbox/                VM on VirtualBox
  qemu/                      VM on QEMU/KVM (virt-manager)
  laptop/                    bare metal (training)

modules/                     standard modules, each behind a my.* flag
  default.nix                imports every standard module
  core/                      always on: user, Home Manager, fonts, base tools
  desktop/                   kde.nix, gnome.nix, i3.nix, audio.nix
  tools/                     android, android-emulator, ios, intercept, network,
                             wireguard, reversing, docker
  dev/                       rust, go, python
  apps/                      wezterm, vscode (personal apps with config)
  profiles/                  mobile.nix: switches on a bundle of tools

custom/                      your own modules: no flag, importing = on
```

## Options

| Option | What it does |
|---|---|
| `my.user.name` / `.description` / `.initialPassword` | Primary account |
| `my.home` | Home Manager config for your user, as one block in `machine.nix` |
| `my.profiles.mobile.enable` | Android + iOS + intercept + network + reversing tools + WireGuard (`mobile` interface) |
| `my.desktop.kde.enable` | KDE Plasma 6 |
| `my.desktop.gnome.enable` | GNOME with GDM (not together with KDE) |
| `my.desktop.i3.enable` | i3 (can be added to KDE or GNOME; pick the session at login) |
| `my.desktop.audio.enable` | PipeWire (on by default with a desktop) |
| `my.tools.android.enable` | adb, jadx, apktool, apksigner, Frida, objection, scrcpy, aapt, Bytecode Viewer, JDK 17 (default Java, `JAVA_HOME`) |
| `my.tools.ios.enable` | usbmuxd, libimobiledevice, ideviceinstaller, ifuse |
| `my.tools.intercept.enable` | Burp Suite Community, mitmproxy |
| `my.tools.network.enable` | Wireshark/tshark, nmap, tcpdump, OpenVPN, WireGuard, socat, netcat, proxychains-ng |
| `my.tools.wireguard.enable` / `.interface` / `.configFile` / `.autostart` | WireGuard from a root-only `.conf` on the machine (default `/etc/wireguard/wg0.conf`, not started at boot) |
| `my.tools.android-emulator.enable` | Android Studio + emulator (off by default) |
| `my.tools.reversing.enable` | Ghidra, radare2 |
| `my.tools.docker.enable` | Docker daemon + `docker` group (group = root-equivalent) |
| `my.dev.rust.enable` | rustc, cargo, rustfmt, clippy, rust-analyzer |
| `my.dev.go.enable` | go, gopls, golangci-lint, delve |
| `my.dev.python.enable` | python3, pipx |
| `my.apps.wezterm.enable` | WezTerm using the default monospace font |
| `my.apps.vscode.enable` | VS Code with AI features, telemetry and auto-updates off |

## Where things go

- **Tools default to the user's profile** (`home-manager.users.<name>.home.packages`).
  Only things that need root go at system level (services, groups, udev, kernel).
- **Your user's apps and one-off tools:** the `my.home` block in section 8 of
  `machine.nix` (editors, browsers, note taking: personal choices).
- **System-level extras:** section 9 of `machine.nix`.
- **Your own setup** (e.g. an editor config): create `custom/<name>.nix`
  following `custom/example.nix`, add it to `imports` in `machine.nix`,
  `git add`, rebuild.

## Contributing a standard module

1. Write `modules/<category>/<name>.nix` with a `my.<category>.<name>.enable`
   option, following an existing module (e.g. `modules/tools/ios.nix`).
2. Add one line to `modules/default.nix`.
3. If it belongs in a profile, add `my.tools.<name>.enable = lib.mkDefault true;`
   to that profile.
4. Open a pull request.

## Notes

- WireGuard (mobile profile): copy your personal config with
  `sudo install -D -m 600 -o root -g root mobile.conf /etc/wireguard/mobile.conf`,
  delete the transferred copy, then `sudo systemctl start wg-quick-mobile`.
  Outside the profile the interface defaults to `wg0` (`/etc/wireguard/wg0.conf`).
  Keep your config in a password manager, never in git: it contains private keys.

- QEMU host: in virt-manager, add a virtiofs filesystem with Target path
  `linux-shares`; it appears at `~/Shared` in the VM.

- Enabling Android tooling accepts Google's Android SDK licence on your behalf
  (`nixpkgs.config.android_sdk.accept_license`).
- Frida: `frida-server` on the device must match `frida --version` here.
- USB passthrough to a VirtualBox VM needs the Extension Pack on the host.
