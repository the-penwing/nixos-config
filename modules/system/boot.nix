# Bootloader and kernel selection.
#
# Purpose:
# - Keep host boot policy explicit and minimal
{pkgs, ...}: {
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
    supportedFilesystems = [
      "exfat"
      "ntfs"
      "vfat"
    ];
    kernel.sysctl = {
      "vm.swappiness" = 20;
      "vm.vfs_cache_pressure" = 50;
      "vm.dirty_ratio" = 15;
      "vm.dirty_background_ratio" = 5;
    };
    tmp = {
      tmp.useTmpfs = true;
      tmp.tmpfsSize = "6G";
    };
  };
  system.activationScripts.text = ''
    ln -sf ${pkgs.bash}/bin/bash /bin/bash
  '';
}
