{pkgs, ...}: {
  programs = {
    fuse = {
      enable = true;
      userAllowOther = true;
    };

    dconf.enable = true;

    wshowkeys.enable = true;

    solaar = {
      enable = true;
      package = pkgs.solaar;
      userService = {
        enable = true;
        window = "hide";
        batteryIcons = "regular";
      };
    };

    firefox = {
      enable = true;
    };
    thunderbird = {
      enable = true;
    };

    nix-ld = {
      enable = true;
    };

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
      pinentryPackage = pkgs.pinentry-curses;
    };

    zsh = {
      enable = true;
      enableCompletion = false;
    };
  };
}
