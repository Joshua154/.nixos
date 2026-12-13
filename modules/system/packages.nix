{
  config,
  host,
  lib,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    vim
    curl
    discord
    git
    git-lfs
    ethtool
    (
      if lib.elem "nvidia" host.profiles.hardware
      then btop-cuda
      else btop
    )
    usbutils
  ];

  environment.etc."current_system_packages".text =
    lib.concatStringsSep "\n" (lib.sort builtins.lessThan
      (lib.unique (map (p: p.name) config.environment.systemPackages)));
}
