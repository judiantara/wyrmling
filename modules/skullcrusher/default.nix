{ self, wyrmling, lib, ... }:

{
  imports = let
    deviceName = "Skullcrusher";
    microvm = wyrmling.inputs.microvm;
    agentvm = wyrmling.inputs.agentvm;
  in [
    ../../hardware/cpu-amd.nix
    ../../hardware/network-printers.nix
    ../../hardware/network-scanner.nix
    ../../hardware/keyboard.nix
    ../../config/bootloader.nix
    ../../config/system.nix
    ../../config/system-packages.nix
    ../../config/systemd-resolved.nix
    ../../config/network-extrahosts.nix
    ../../config/zram-swap.nix
    ../../config/console-disabled.nix
    ../../config/sleep-disabled.nix
    ../../config/zsh.nix
    ../../config/ssh.nix
    ../../config/ssl.nix
    ../../config/ca-certificates.nix
    ../../config/pipewire-audio.nix
    ../../config/age-encryption.nix
    ../../config/git.nix
    ../../config/firewall/kdeconnect.nix
    ../../config/firewall/syncthing.nix
    ../../users/judiantara
    ../workhorses
    ./networking.nix
    (import ../../config/disk/efi-luks-btrfs.nix { name = "${deviceName}"; device = "/dev/disk/by-id/nvme-SAMSUNG_MZVLB1T0HBLR-000L2_S4DZNF0N635346_1"; })
    (import ../../config/luks-device.nix         { name = "${deviceName}"; })
    (import ../../config/tpm-boot.nix            { name = "${deviceName}"; })
    microvm.nixosModules.host
    agentvm.nixosModules.default
  ]
  ++ lib.optional (builtins.pathExists (self + "/configuration.nix")) (self + "/configuration.nix");

  boot.loader.systemd-boot.consoleMode = lib.mkForce "0";
}
