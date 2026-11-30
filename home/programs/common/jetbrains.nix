{ pkgs, ... }:

{
  home.packages = with pkgs.jetbrains; [
    # idea
    # pycharm
    # datagrip

    # webstorm
    # rust-rover
  ];
}