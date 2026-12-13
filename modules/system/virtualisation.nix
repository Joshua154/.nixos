{
  host,
  lib,
  pkgs,
  username,
  ...
}: let
  inherit (host.features) libvirt virtualBox;
in {
  users.users.${username}.extraGroups =
    lib.optional libvirt "libvirtd" ++ lib.optional virtualBox "vboxusers";

  environment.systemPackages = lib.optionals libvirt (with pkgs; [
    virt-manager
    virt-viewer
    osinfo-db
  ]);

  virtualisation = {
    docker = {
      enable = true;
      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };

    libvirtd = {
      enable = libvirt;
      qemu.swtpm.enable = libvirt;
    };
    spiceUSBRedirection.enable = libvirt;
    virtualbox.host.enable = virtualBox;
  };
}
