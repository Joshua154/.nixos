let
  commonServices = ["cloudflared" "samba" "syncthing" "tailscale"];
in rec {
  system = "x86_64-linux";
  # Compatibility defaults for existing data; do not bump with package updates.
  stateVersion = "25.05";
  theme = "balcony";

  user = {
    name = "joshua";
    fullName = "Joshua Neunert";
    email = "joshua.neunert@gmail.com";
  };

  localization = {
    timeZone = "Europe/Berlin";
    defaultLocale = "en_US.UTF-8";
    regionalLocale = "de_DE.UTF-8";
  };

  # Hosts override individual defaults. Lists replace the shared list.
  defaults = {
    build = {
      max-jobs = 2;
      cores = 3;
    };
    features = {
      libvirt = false;
      virtualBox = false;
    };
    profiles = {
      networking = ["networkmanager" "openconnect"];
      displayManager = "gdm";
      desktops = ["gnome" "hyprland"];
      # Optional profiles include "gaming", "creative" and "recording".
      programs = ["kdeconnect" "productivity"];
      services = commonServices;
    };

    nixLd = true;
    secureBoot = false;
  };

  hosts = {
    desktop = {
      secureBoot = true;
      profiles = {
        boot = "limine-dual-boot";
        hardware = ["nvidia"];
        programs = defaults.profiles.programs ++ ["gaming"];
      };
    };

    laptop = {
      build.cores = 2;
      profiles = {
        boot = "systemd-boot";
        hardware = ["intel"];
        desktops = ["hyprland" "gnome"];
        services = commonServices ++ ["nfc"];
      };
    };
  };
}
