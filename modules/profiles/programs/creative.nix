{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    gimp
    krita
    kdePackages.kdenlive
  ];
}
