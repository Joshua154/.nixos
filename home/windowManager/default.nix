{
  host,
  lib,
  ...
}: {
  # Some desktops (e.g. Qtile) are fully configured in the system profile.
  imports = map (name: ./. + "/${name}") (lib.filter
    (name: builtins.pathExists (./. + "/${name}/default.nix"))
    host.profiles.desktops);
}
