{ lib, ... }:

{
  services.pulseaudio.enable = lib.mkForce false;

  # Enable sound with pipewire.
  security.rtkit.enable = true;

  services.pipewire = {
    enable = lib.mkForce true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
    wireplumber.enable = true;
  };
}
