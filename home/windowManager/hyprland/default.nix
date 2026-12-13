{pkgs, ...}: {
  imports = [
    ./hyprland.nix
    ./lock.nix
    ./caelestia.nix
    ./wayvnc.nix
  ];

  home.packages = with pkgs; [
    brightnessctl
    fuzzel # dmenu for `caelestia clipboard` / `caelestia emoji`
    nwg-displays
    pamixer
    pavucontrol
    playerctl
    qalculate-gtk
    waypaper
    wlogout
    wireplumber
  ];

  home.sessionVariables = {
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
  };
}
