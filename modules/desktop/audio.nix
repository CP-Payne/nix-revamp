# PipeWire audio. Desktops switch this on by default; machine.nix can turn it off.
{ config, lib, ... }:
let
  cfg = config.mwr.desktop.audio;
in
{
  options.mwr.desktop.audio.enable = lib.mkEnableOption "PipeWire audio";

  config = lib.mkIf cfg.enable {
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };
}
