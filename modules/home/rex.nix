# modules/home/rex.nix
{
  inputs,
  system,
  ...
}: {
  imports = [inputs.rex.homeManagerModules.default];

  programs.rex.enable = true;
  services.rex.enable = true;

  home.packages = [inputs.rex-rune.packages.${system}.default];
}
