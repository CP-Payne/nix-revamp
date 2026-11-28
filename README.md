# nix-revamp

MWR NixOS configuration. One repo, one file to edit: `machine.nix`.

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
   `sudo nixos-rebuild switch --flake .#mwr`

To update later: `git pull`, then rebuild.

## Layout

```
flake.nix                    plumbing: never needs editing
machine.nix                  THE file you edit
hardware-configuration.nix   yours: copied from /etc/nixos (not in the repo)

hosts/                       pick ONE in machine.nix
  virtualbox/                VM on a hypervisor
  laptop/                    bare metal (training)

modules/                     standard modules, each behind an mwr.* flag
  default.nix                imports every standard module
  core/                      always on: user, Home Manager, base tools
  desktop/                   kde.nix, i3.nix, audio.nix
  tools/                     android, android-emulator, ios, intercept
  profiles/                  mobile.nix: switches on a bundle of tools

custom/                      your own modules: no flag, importing = on
```

## Options

| Option | What it does |
|---|---|
| `mwr.user.name` / `.description` / `.initialPassword` | Primary account |
| `mwr.profiles.mobile.enable` | Android + iOS + intercept tools |
| `mwr.desktop.kde.enable` | KDE Plasma 6 |
| `mwr.desktop.i3.enable` | i3 (both desktops can be on; pick at login) |
| `mwr.desktop.audio.enable` | PipeWire (on by default with a desktop) |
| `mwr.tools.android.enable` | adb, jadx, apktool, apksigner, Frida, objection, scrcpy |
| `mwr.tools.ios.enable` | usbmuxd, libimobiledevice, ideviceinstaller, ifuse |
| `mwr.tools.intercept.enable` | Burp Suite Community, mitmproxy |
| `mwr.tools.android-emulator.enable` | Android Studio + emulator (off by default) |

## Where things go

- **Tools default to the user's profile** (`home-manager.users.<name>.home.packages`).
  Only things that need root go at system level (services, groups, udev, kernel).
- **One-off extras:** section 7 of `machine.nix`.
- **Your own setup** (e.g. an editor config): create `custom/<name>.nix`
  following `custom/example.nix`, add it to `imports` in `machine.nix`,
  `git add`, rebuild.

## Contributing a standard module

1. Write `modules/<category>/<name>.nix` with an `mwr.<category>.<name>.enable`
   option, following an existing module (e.g. `modules/tools/ios.nix`).
2. Add one line to `modules/default.nix`.
3. If it belongs in a profile, add `mwr.tools.<name>.enable = lib.mkDefault true;`
   to that profile.
4. Open a pull request.

## Notes

- Enabling Android tooling accepts Google's Android SDK licence on your behalf
  (`nixpkgs.config.android_sdk.accept_license`).
- Frida: `frida-server` on the device must match `frida --version` here.
- USB passthrough to a VirtualBox VM needs the Extension Pack on the host.
