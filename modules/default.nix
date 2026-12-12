# Every standard module. Each one does nothing until its my.* flag is
# switched on in machine.nix, so it is safe to import all of them everywhere.
#
# Adding a standard module = create the file + add one line here.
{
  imports = [
    ./core

    ./desktop/kde.nix
    ./desktop/i3.nix
    ./desktop/gnome.nix
    ./desktop/audio.nix

    ./tools/android.nix
    ./tools/android-emulator.nix
    ./tools/ios.nix
    ./tools/intercept.nix
    ./tools/network.nix
    ./tools/wireguard.nix

    ./profiles/mobile.nix
  ];
}
