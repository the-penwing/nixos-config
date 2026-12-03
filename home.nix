# home.nix
{...}: {
  home.stateVersion = "25.11";
  home.enableNixpkgsReleaseCheck = false;
  imports = [./modules/home];
}
