{pkgs, ...}: {
  home.packages = with pkgs; [
    celluloid
    (spotify.overrideAttrs (old: {
      postFixup =
        (old.postFixup or "")
        + ''
          wrapProgram $out/bin/spotify --add-flags "--ozone-platform=wayland"
        '';
    }))
  ];
}
