{
  lib,
  pkgs,
  ...
}: {
  programs.steam.enable = true;

  environment.systemPackages = [
    pkgs.wineWow64Packages.stable
    (import ../../system/overwrites/pandora-launcher.nix {inherit lib pkgs;})
  ];
}
