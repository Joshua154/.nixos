{pkgs}: {
  media = pkgs.mkShellNoCC {
    packages = with pkgs; [ffmpeg exiftool mediainfo];
  };

  native = pkgs.mkShell {};
}
