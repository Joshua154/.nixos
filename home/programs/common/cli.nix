{pkgs, ...}: {
  home.packages = with pkgs; [
    unzip
    fzf
    ripgrep
    jq

    atool
    file-roller
  ];

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
    atuin.enable = true;
    feh.enable = true;
    zoxide = {
      enable = true;
      options = ["--cmd cd"];
    };
  };
}
