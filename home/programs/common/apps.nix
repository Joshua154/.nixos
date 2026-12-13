{pkgs, ...}: {
  home.packages = with pkgs; [
    beeper
    bitwarden-desktop
    bws
    codex
    gh
    obsidian
    pdfarranger
    t3code
    thunderbird
    zathura
  ];
}
