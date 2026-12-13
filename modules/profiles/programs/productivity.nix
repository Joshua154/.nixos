{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    antigravity-cli
    burpsuite
    claude-code
    devenv
    httpie-desktop
    teams-for-linux
    termius
    vscode
  ];
}
