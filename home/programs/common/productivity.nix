{pkgs, ...}: {
  home.packages = with pkgs; [
    antigravity-cli
    beeper
    bitwarden-desktop
    bws
    claude-code
    gh
    obsidian
    pdfarranger
    t3code
    teams-for-linux
    thunderbird
    zathura
  ];
}
