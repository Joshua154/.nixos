{
  pkgs,
  username,
  ...
}: {
  services = {
    openssh = {
      enable = true;
      openFirewall = false;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = true;
        AllowUsers = [username];
      };
    };

    printing.enable = true;

    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
    pulseaudio.enable = false;

    blueman.enable = true;
    udev.packages = [pkgs.via];
    flatpak.enable = true;
    libinput = {
      enable = true;

      touchpad = {
        tapping = true;
        middleEmulation = true;
      };
    };
  };

  # Enable mDNS for discovery
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    settings.publish = {
      disable-publishing = false;
      disable-user-service-publishing = false;
      publish-addresses = true;
    };
  };

  # Open the specific ports UxPlay needs
  networking.firewall = {
    allowedTCPPorts = [7000 7001 7100];
    allowedUDPPorts = [5353 6000 6001 7011]; # 5353 is for mDNS
  };
}
