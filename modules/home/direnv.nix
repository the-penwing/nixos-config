# modules/home/direnv.nix
_: {
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableZshIntegration = true;
    config.global = {
      log_filter = "^$";
    };
    stdlib = ''
      direnv_layout_dir() {
        echo "$HOME/.cache/direnv/layouts/''${PWD//\//_}"
      }
    '';
  };
}
