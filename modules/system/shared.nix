# Shared configuration modules that are common across all hosts
{
  pkgs,
  lib,
  settings,
  ...
}: {
  imports = [
    ./boot.nix
    ./development.nix
    ./fonts.nix
    ./graphics.nix
    ./hardware.nix
    ./network.nix
    ./nix.nix
    ./packages.nix
    ./programs.nix
    ./security.nix
    ./services.nix
    ./users.nix
    ./virtualisation.nix
  ];

  time.timeZone = settings.localization.timeZone;

  i18n = {
    defaultLocale = settings.localization.defaultLocale;
    extraLocaleSettings = {
      LC_MEASUREMENT = settings.localization.regionalLocale;
      LC_MONETARY = settings.localization.regionalLocale;
      LC_TIME = settings.localization.regionalLocale;
    };
  };

  programs.localsend.enable = true;
  system.stateVersion = settings.stateVersion;

  xdg.portal = {
    enable = true;
    extraPortals = lib.mkDefault [pkgs.xdg-desktop-portal-gtk];
    config.common.default = lib.mkDefault "*";
  };
}
