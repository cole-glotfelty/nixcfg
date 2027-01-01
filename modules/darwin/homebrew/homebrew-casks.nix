{ config, lib, pkgs, ... }:

with lib;
let cfg = config.features.homebrew.casks;
in {
  options.features.homebrew.casks.enable = mkEnableOption (lib.mdDoc ''
    Homebrew Cask applications for macOS GUI apps.

    Included apps:
    - Media: Audacity, OBS, Blender, GIMP, XLD, MakeMKV
    - Productivity: DrawIO, Numi, Picard
    - Communication: Signal
    - Utilities: Mullvad VPN, Transmission, Tor Browser
    - System: UTM, Raspberry Pi Imager

    Dependencies: features.homebrew.enable
  '');

  config = mkIf cfg.enable {
    homebrew = {
      enable = true;
      casks = [
        "audacity"
        "blender"
        "drawio"
        "makemkv"
        "mullvad-vpn"
        "musicbrainz-picard"
        "numi"
        "obs"
        "raspberry-pi-imager"
        "signal"
        "transmission"
        "tor-browser"
        "utm"
        "xld"
        "gimp"
        "rockboxutility"
      ];
    };
  };
}
