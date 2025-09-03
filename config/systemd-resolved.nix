{ ... }:

{
  # Enable systemd-resolved for DNS resolution
  services.resolved = {
    enable = true;
    settings.Resolve = {
      Domains     = [ "~." ];
      DNSSEC      = "allow-downgrade";
      DNSOverTLS  = "opportunistic";
      LLMNR       = "false";
      FallbackDNS = [
        "1.1.1.3"
        "1.0.0.3"
      ];
    };
  };

  # open firewall for mDNS
  networking.firewall.allowedUDPPorts = [ 5353 ];
}
