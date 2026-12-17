{ config
, lib
, pkgs
, ...
}:
let
  tmuxs = pkgs.writeShellScriptBin "tmuxs" ''
    SOCK="$(upfind . -name '.tmux*' 2>/dev/null)"
    if [ -n "$SOCK" ]; then
        tmux -S "$(realpath "$SOCK")" "$@"
    else
        SOCKNAME=$(realpath ".tmux_$(pwd | rev | cut -d'/' -f1 | rev)")
        echo "Creating $SOCKNAME"
        tmux -S "$SOCKNAME" "$@"
    fi
  '';
in
{
  options.configs.cli.tmux.enable = lib.mkEnableOption "tmux" // {
    default = true;
  };

  config = lib.mkIf config.configs.cli.tmux.enable {
    programs.tmux = {
      enable = true;
      keyMode = "vi";
      mouse = true;
      clock24 = true;
      sensibleOnTop = true;
      shortcut = "space";
      baseIndex = 1;
      shell = lib.getExe config.configs.defaultShell;
      # TODO: global theming
      plugins = with pkgs.tmuxPlugins; [
        yank
        {
          plugin = pkgs.rose-pine-tmux;
          extraConfig = ''
            set -g @rose_pine_variant "main"
            set -g @rose_pine_date_time "%d/%m/%y %H:%M"
            set -g @rose_pine_bar_bg_disable "on"
            set -g @rose_pine_disable_active_window_menu "on"
            set -g @rose_pine_directory "on"
            set -g @rose_pine_left_separator " "
            set -g @rose_pine_right_separator " "
            set -g @rose_pine_field_separator " "
            set -g @rose_pine_window_separator "  "
            set -g @rose_pine_session_icon "󰖯"
            set -g @rose_pine_folder_icon "󰉖"
            set -g @rose_pine_date_time_icon ""
            set -g @rose_pine_window_status_separator " "
          '';
        }
      ];
      extraConfig = ''
        set -sg escape-time 10
        set -g default-terminal "tmux-256color"
        set-option -sa terminal-overrides ",xterm*:Tc"
        set -g renumber-windows on
        set -g status-interval 1

        bind -n M-A previous-window
        bind -n M-D next-window
        bind C-l send-keys 'C-l'
        bind C-k kill-session

        bind '"' split-window -c "#{pane_current_path}"
        bind '%' split-window -h -c "#{pane_current_path}"

        bind-key -T copy-mode-vi v send-keys -X begin-selection
        bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
        bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel

        # https://github.com/christoomey/vim-tmux-navigator
        vim_pattern='(\S+/)?g?\.?(view|l?n?vim?x?|fzf)(diff)?(-wrapped)?'
        is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
            | grep -iqE '^[^TXZ ]+ +''${vim_pattern}$'"
        bind-key -n 'C-h' if-shell "$is_vim" 'send-keys C-h'  'select-pane -L'
        bind-key -n 'C-j' if-shell "$is_vim" 'send-keys C-j'  'select-pane -D'
        bind-key -n 'C-k' if-shell "$is_vim" 'send-keys C-k'  'select-pane -U'
        bind-key -n 'C-l' if-shell "$is_vim" 'send-keys C-l'  'select-pane -R'
        tmux_version='$(tmux -V | sed -En "s/^tmux ([0-9]+(.[0-9]+)?).*/\1/p")'
        if-shell -b '[ "$(echo "$tmux_version < 3.0" | bc)" = 1 ]' \
            "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\'  'select-pane -l'"
        if-shell -b '[ "$(echo "$tmux_version >= 3.0" | bc)" = 1 ]' \
            "bind-key -n 'C-\\' if-shell \"$is_vim\" 'send-keys C-\\\\'  'select-pane -l'"

        bind-key -T copy-mode-vi 'C-h' select-pane -L
        bind-key -T copy-mode-vi 'C-j' select-pane -D
        bind-key -T copy-mode-vi 'C-k' select-pane -U
        bind-key -T copy-mode-vi 'C-l' select-pane -R
        bind-key -T copy-mode-vi 'C-\' select-pane -l
      '';
    };

    home.packages = [
      tmuxs
    ];
  };
}
