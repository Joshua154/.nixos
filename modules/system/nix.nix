{
  host,
  settings,
  ...
}: {
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    # Deduplicate in a low-priority maintenance job, outside the build path.
    optimise = {
      automatic = true;
      dates = ["Sun 04:00"];
    };

    settings = {
      inherit (host.build) max-jobs cores;
      experimental-features = ["nix-command" "flakes"];
      trusted-users = [settings.user.name];
    };
  };
}
