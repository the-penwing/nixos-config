# modules/system/networking.nix
# Networking and locale defaults for nixos-p14s.
#
# Security notes:
# - Keep OpenSSH disabled (Tailscale SSH is preferred)
# - Keep firewall explicitly enabled and only open ports required for known tools
_: {
  networking = {
    hostName = "nixos-p14s";
    networkmanager.enable = false;
    useNetworkd = true;
    useDHCP = false;

    wireless.iwd = {
      enable = true;
      settings = {
        General.EnableNetworkConfiguration = true;
      };
    };

    firewall = {
      enable = true;
      allowedTCPPorts = [
        8080
        8000
        2234 # Soulseek
        2235 # Soulseek
        47984 # Sunshine
        47989 # Sunshine
        48010 # Sunshine
      ];
      # All Sunshine
      allowedUDPPorts = [
        47998
        47999
        48000
        48002
        48010
      ];
    };
  };

  systemd.network = {
    wait-online.enable = false;
    networks."10-wired" = {
      matchConfig.Name = "en*";
      networkConfig.DHCP = "yes";
    };
  };

  services.resolved.enable = true;

  time.timeZone = "Australia/Sydney";
  i18n = {
    defaultLocale = "en_AU.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "en_AU.UTF-8";
      LC_IDENTIFICATION = "en_AU.UTF-8";
      LC_MEASUREMENT = "en_AU.UTF-8";
      LC_MONETARY = "en_AU.UTF-8";
      LC_NAME = "en_AU.UTF-8";
      LC_NUMERIC = "en_AU.UTF-8";
      LC_PAPER = "en_AU.UTF-8";
      LC_TELEPHONE = "en_AU.UTF-8";
      LC_TIME = "en_AU.UTF-8";
    };
  };
}
