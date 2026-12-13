{pkgs, ...}: {
  home.packages = with pkgs; [
    gromit-mpx
    fastfetch
    nix-your-shell
  ];

  programs = {
    yazi = {
      enable = true;
      enableBashIntegration = true;
      shellWrapperName = "y";
    };
  };

  services = {
    copyq.enable = true;
    network-manager-applet.enable = true;
  };
}
