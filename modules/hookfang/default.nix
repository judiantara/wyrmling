{ self, wyrmling, lib, ... }:

{
  imports = let
    deviceName = "Hookfang";
    microvm = wyrmling.inputs.microvm;
    agentvm = wyrmling.inputs.agentvm;
  in [
    ../../hardware/cpu-amd.nix
    ../../hardware/network-scanner.nix
    ../../hardware/network-printers.nix
    ../../hardware/keyboard.nix
    ../../hardware/bluetooth.nix
    ../../hardware/auto-cpufreq.nix
    ../../config/bootloader.nix
    ../../config/system.nix
    ../../config/system-packages.nix
#     ../../config/networkmanager.nix
    ../../config/networkmanager-openvpn.nix
    ../../config/systemd-resolved.nix
    ../../config/network-extrahosts.nix
#    ../../config/console-disabled.nix
    ../../config/sleep-disabled.nix
#     ../../config/zram-swap.nix
    ../../config/zsh.nix
    ../../config/ssh.nix
    ../../config/ssl.nix
    ../../config/ca-certificates.nix
    ../../config/pipewire-audio.nix
    ../../config/yubikey.nix
    ../../config/age-encryption.nix
    ../../config/git.nix
    ../../config/flatpak.nix
    ../../config/podman.nix
    ../../config/firewall/impress-remote.nix
    ../../config/firewall/kdeconnect.nix
    ../../config/firewall/mac-winbox.nix
    ../../config/firewall/syncthing.nix
    ../../users/judiantara
#     ../workhorses
    ./networking.nix
#    (import ../../config/disk/efi-luks-btrfs.nix { name = "${deviceName}"; device = "/dev/disk/by-id/ata-KYO_1TB_2025030400012522"; })
    (import ../../config/disk/efi-luks-ext4.nix { name = "${deviceName}"; device = "/dev/disk/by-id/nvme-KINGSTON_OM8PCP3512F-AB_50026B7683DB1A92"; })
    (import ../../config/luks-device.nix        { name = "${deviceName}"; })
    (import ../../config/tpm-boot.nix           { name = "${deviceName}"; })
    microvm.nixosModules.host
    agentvm.nixosModules.default
  ]
  ++ lib.optional (builtins.pathExists (self + "/configuration.nix")) (self + "/configuration.nix");

#   services.pipewire = {
#     extraConfig.pipewire-pulse."30-network-discover" = {
#       "pulse.cmd" = [
#         { cmd = "load-module"; args = "module-zeroconf-discover"; }
#       ];
#     };
#   };

  boot.loader.systemd-boot.consoleMode = lib.mkForce "0";
}
