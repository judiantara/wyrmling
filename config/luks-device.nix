{ name }:
{ lib, ... }:
{
  boot.initrd = {
    luks = {
      devices.${name} = {
        device = "/dev/disk/by-partlabel/${name}";
        crypttabExtraOpts = ["fido2-device=auto"];
      };
    };
  };
}
