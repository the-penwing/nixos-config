{
  inputs,
  pkgs,
  ...
}: {
  hardware = {
    amdgpu.initrd.enable = true;

    acpilight.enable = true;

    firmware = pkgs.lib.mkForce (let
      oldFirmware =
        inputs.nixpkgs-old.legacyPackages.${pkgs.stdenv.hostPlatform.system}.linux-firmware;
    in [
      (pkgs.linux-firmware.overrideAttrs (old: {
        postInstall =
          (old.postInstall or "")
          + ''
            rm -f $out/lib/firmware/ath11k/WCN6855/hw2.0/amss.bin.zst
            install -Dm644 ${oldFirmware}/lib/firmware/ath11k/WCN6855/hw2.0/amss.bin \
              $out/lib/firmware/ath11k/WCN6855/hw2.0/amss.bin
          '';
      }))
    ]);
  };

  services.udev.extraRules = ''
    SUBSYSTEM=="backlight", KERNEL=="amdgpu_bl1", GROUP="video", MODE="0664"
  '';
}
