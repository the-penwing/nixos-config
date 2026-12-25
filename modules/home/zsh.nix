{
  config,
  pkgs,
  ...
}: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    defaultKeymap = "emacs";

    history = {
      size = 50000;
      save = 50000;
      path = "${config.home.homeDirectory}/.zsh_history";
      ignoreAllDups = true;
      ignoreSpace = true;
      expireDuplicatesFirst = true;
      share = true;
    };

    shellAliases = {
      update-repo-dotfiles = "~/nixos-config/scripts/sync-dotfiles push";
      update-home-dotfiles = "~/nixos-config/scripts/sync-dotfiles pull";
      rebuild = "~/nixos-config/scripts/rebuild";
      rollback-system = "~/nixos-config/scripts/rollback";

      python3 = "python3.14";
      python = "python3.14";
      pip = "uv pip";
      rust-docs = "xdg-open \"$(rustc --print sysroot)/share/doc/rust/html/index.html\"";
      ns = "nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history";
      nso = "nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --bind 'enter:execute(nix-search-tv preview {})+accept'";
      sesh-fzf = "sesh connect \"$(sesh list | fzf)\"";

      ls = "eza --icons=auto";
      ll = "eza --icons -l";
      la = "eza --icons -la";
      tree = "eza --icons -T";
    };

    autosuggestion = {
      enable = true;
      strategy = [
        "history"
        "completion"
      ];
    };

    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
      }
      {
        name = "fzf-git";
        src = "${pkgs.fzf-git-sh}/share/fzf-git-sh";
        file = "fzf-git.sh";
      }
    ];

    initContent = ''
      # --- Environment ---
      export ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
      export GPG_TTY="$TTY"
      export TIMEFMT=$'\nreal %*E\nuser %*U\nsys %*S\n'
      typeset -U path fpath

      export XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
      if [ -z "$WAYLAND_DISPLAY" ]; then
        for sock in "$XDG_RUNTIME_DIR"/wayland-[0-9](N); do
          if [ -S "$sock" ]; then
            export WAYLAND_DISPLAY=$(basename "$sock")
            break
          fi
        done
      fi

      # --- Completion styling (fzf-tab) ---
      zstyle ':fzf-tab:*' fzf-flags --color=dark '--color=fg:-1,bg:-1,hl:#5fff87,fg+:-1,bg+:-1,hl+:#ffaf5f' '--color=info:#af87ff,prompt:#5fff87,pointer:#ff87d7,marker:#ff87d7,spinner:#ff87d7' --style default
      zstyle ':fzf-tab:*' fzf-min-height 6

      # --- Widgets ---
      # sesh session switcher
      function sesh-sessions() {
        local session
        session=$(sesh list -t -c | fzf --height 40% --reverse --border-label ' sesh ' --border --prompt '⚡  ')
        zle reset-prompt >/dev/null 2>&1

        if [[ -n "$session" ]]; then
          exec </dev/tty
          exec <&1
          sesh connect "$session"
        fi
      }
      zle -N sesh-sessions

      direnv-sizes() {
        nix-store --gc --print-roots | grep -E 'direnv' | while read -r root _ p; do
          printf '%s\t%s\n' "$(nix path-info -S "$p" | cut -f2)" "$root"
        done | sort -n | numfmt --to=iec --field=1
      }

      # Application keypad mode
      function zle-line-init() {
        [[ -n ''${terminfo[smkx]} ]] && echoti smkx
      }
      function zle-line-finish() {
        [[ -n ''${terminfo[rmkx]} ]] && echoti rmkx
      }
      zle -N zle-line-init
      zle -N zle-line-finish

      # Prefix history search
      autoload -U up-line-or-beginning-search
      autoload -U down-line-or-beginning-search
      zle -N up-line-or-beginning-search
      zle -N down-line-or-beginning-search

      # --- Keybindings ---
      # Delete
      bindkey "^[[3~" delete-char

      # Alt+S: sesh
      bindkey -M emacs '\es' sesh-sessions

      # Up/Down: prefix history search
      bindkey '^[[A' up-line-or-beginning-search
      bindkey '^[OA' up-line-or-beginning-search
      bindkey '^[[B' down-line-or-beginning-search
      bindkey '^[OB' down-line-or-beginning-search

      # Home/End: history start/end
      bindkey "''${terminfo[khome]}" beginning-of-buffer-or-history
      bindkey "''${terminfo[kend]}" end-of-buffer-or-history
      bindkey '^[[1~' beginning-of-buffer-or-history
      bindkey '^[[4~' end-of-buffer-or-history

      # PgUp/PgDn: line start/end
      bindkey '^[[5~' beginning-of-line
      bindkey '^[[6~' end-of-line

      # Remove BSD fetch completions
      compdef -d fetch

      # gt completions
      command -v gt >/dev/null && source <(gt completion zsh)
    '';
  };
  home.sessionPath = [
    "$HOME/nixos-config/scripts"
    "$HOME/.cargo/bin"
    "$HOME/go/bin"
  ];
  home.sessionVariables = {
    BAT_THEME = "Dracula";
    MANPAGER = "nvim +Man!";
    SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
    SDKROOT = "${config.home.homeDirectory}/dev/sdks/MacOSX15.5.sdk";
    PICO_SDK_PATH = "${config.home.homeDirectory}/dev/hardware/pico2/cc/pico-sdk";
    BEMOJI_PICKER_CMD = "fuzzel -d";
  };
}
