{ ... }:

{
  imports = [
    ./development
    # ./development/plan9port.nix
    ./desktop/niri.nix
    ./desktop/gnome.nix
    ./desktop/apps.nix
    ./services/audio.nix
    ./services/printing.nix
    ./virtualization/qemu.nix
  ];
}
