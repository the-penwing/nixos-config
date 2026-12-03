# Hardware-specific runtime support.
#
# Purpose:
# - Keep hardware enablement separate from service and package concerns
{pkgs, ...}: {
  security.rtkit.enable = true;

  services = {
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      extraConfig.pipewire."10-clock" = {
        "context.properties" = {
          "default.clock.rate" = 48000;
          "default.clock.quantum" = 1024;
          "default.clock.min-quantum" = 512;
          "default.clock.max-quantum" = 8192;
        };
      };
    };
    udev.extraRules = ''
      SUBSYSTEMS=="usb", ATTRS{idVendor}=="2e8a", MODE="0666", TAG+="uaccess"
    '';
  };

  hardware.graphics = {
    enable = true;
    extraPackages = [
      pkgs.mesa.opencl
    ];
  };

  hardware.bluetooth.enable = true;
}
