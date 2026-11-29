# home.nix
{inputs, ...}: {
  home.stateVersion = "25.11";
  home.enableNixpkgsReleaseCheck = false;
  imports = [./modules/home];
}
