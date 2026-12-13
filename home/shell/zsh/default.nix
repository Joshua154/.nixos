{
  hostname,
  pkgs,
  settings,
  ...
}: {
  home.file = {
    ".p10k.zsh" = {
      source = ./p10k.zsh;
    };
  };

  home.packages = with pkgs; [
    lsd
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 5000;
      save = 5000;
      share = true;
      ignoreSpace = true;
      ignoreDups = true;
      expireDuplicatesFirst = true;
    };

    shellAliases = {
      ls = "lsd";
      c = "clear";
      uniupdate = "git add .; git commit -m update; git push";
      clip = "xclip -selection clipboard";
      rebuild-check = "nix flake check --no-build --no-write-lock-file ~/.nixos";
      rebuild-build = "nix build --no-link --print-out-paths --no-write-lock-file ~/.nixos#checks.${settings.system}.${hostname}";
      rebuild = "nixos-rebuild switch --sudo --flake ~/.nixos#${hostname}";
    };

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];

    initContent = ''
      # Completion styling
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
      zstyle ':completion:*' menu no
      zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
      zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

      # Inject nix-shell and nix develop with Zsh
      eval "$(nix-your-shell zsh)"

      [[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

      bindkey '^[[1;5D' backward-word
      bindkey '^[[1;5C' forward-word
    '';
  };
}
