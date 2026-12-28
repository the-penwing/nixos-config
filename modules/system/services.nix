# System services and daemon lifecycle.
#
# Purpose:
# - Keep service declarations readable
# - Prefer socket activation/on-demand startup where practical
{pkgs, ...}: {
  documentation = {
    enable = true;
    man = {
      man-db.enable = false;
      mandoc.enable = true;
      cache.enable = true;
    };
    info.enable = true;
    doc.enable = true;
    dev.enable = true;
  };

  services = {
    tailscale.enable = true;
    dbus.enable = true;

    syncthing = {
      enable = true;
      user = "benvl";
      dataDir = "/home/benvl/.local/share/syncthing";
      openDefaultPorts = true;
    };

    upower.enable = true;

    gvfs.enable = true;

    udisks2.enable = true;

    udev.packages = [pkgs.udiskie];

    pcscd = {
      enable = true;
      plugins = [pkgs.ccid];
    };

    printing = {
      enable = true;
    };

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    locate = {
      enable = true;
      package = pkgs.plocate;
    };

    flatpak.enable = true;

    speechd.enable = false;
  };
}
