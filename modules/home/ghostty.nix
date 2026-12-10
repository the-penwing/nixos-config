{
  inputs,
  system,
  ...
}: {
  programs.ghostty = {
    enable = true;
    package = inputs.ghostty.packages.${system}.default;
    enableZshIntegration = false;
    settings = {
      theme = "Dracula";
      font-family = "MesloLGS Nerd Font Mono";
      font-size = 12;
      adjust-cell-height = 1;
      window-padding-x = 5;
      window-padding-y = 5;
      window-decoration = "none";
      background-opacity = 0.70;
      background-blur = false;
      window-save-state = "always";
      auto-update = "off";
      clipboard-read = "allow";
      clipboard-write = "allow";
      copy-on-select = "clipboard";
      focus-follows-mouse = true;
      shell-integration = "zsh";
      shell-integration-features = "no-cursor,sudo,title";
      scrollback-limit = 20000;
      mouse-hide-while-typing = true;
      cursor-style = "block";
      cursor-style-blink = true;

      keybind = [
        "ctrl+enter=text:\\r"
        "ctrl+j=text:\\n"

        # Splits & Zoom
        "alt+backslash=new_split:right"
        "alt+shift+backslash=new_split:right"
        "alt+minus=new_split:down"
        "alt+shift+apostrophe=new_split:down"
        "alt+z=toggle_split_zoom"
        "alt+x=close_surface"
        "alt+space=equalize_splits"

        # Pane Nav
        "alt+h=goto_split:left"
        "alt+j=goto_split:down"
        "alt+k=goto_split:up"
        "alt+l=goto_split:right"

        # Pane Resizing
        "alt+shift+h=resize_split:left,25"
        "alt+shift+j=resize_split:down,25"
        "alt+shift+k=resize_split:up,25"
        "alt+shift+l=resize_split:right,25"

        # Tabs (1 indexed)
        "alt+c=new_tab"
        "alt+n=next_tab"
        "alt+p=previous_tab"
        "alt+1=goto_tab:1"
        "alt+2=goto_tab:2"
        "alt+3=goto_tab:3"
        "alt+4=goto_tab:4"
        "alt+5=goto_tab:5"
        "alt+6=goto_tab:6"
        "alt+7=goto_tab:7"
        "alt+8=goto_tab:8"
        "alt+9=goto_tab:9"

        # Reload Config
        "alt+r=reload_config"
      ];
    };
  };
}
