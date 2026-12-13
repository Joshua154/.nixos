{pkgs, ...}: {
  environment.systemPackages = [pkgs.openconnect];
  networking.networkmanager.plugins = [pkgs.networkmanager-openconnect];
}
