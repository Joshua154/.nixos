{lib, ...}: {
  services.xserver = {
    enable = lib.mkDefault true;
    xkb.layout = "us";
  };

  # Steam enables the 32-bit drivers when the gaming profile is selected.
  hardware.graphics.enable = lib.mkDefault true;
}
