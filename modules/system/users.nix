{
  pkgs,
  settings,
  ...
}: let
  inherit (settings.user) name fullName;
in {
  users = {
    defaultUserShell = pkgs.zsh;

    users.${name} = {
      isNormalUser = true;
      description = fullName;
      extraGroups = [
        "audio"
        "dialout"
        "docker"
        "kvm"
        "networkmanager"
        "video"
        "wheel"
        "input"
      ];
    };
  };
}
