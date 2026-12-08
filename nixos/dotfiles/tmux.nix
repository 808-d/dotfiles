{ pkgs, ... }:
{
  programs.tmux = {
    enable = true;

    plugins = with pkgs; [
      tmuxPlugins.resurrect
      {
        plugin = tmuxPlugins.continuum;
        extraConfig = ''
          set -g @continuum-restore 'on'
          set -g @continuum-save-interval '15'
        '';
      }
    ];

    extraConfig = ''
              # Transparent background
                  # Pane navigation
                  bind h select-pane -L
                  bind j select-pane -D
                  bind k select-pane -U
                  bind l select-pane -R

                  # Window navigation
                  bind-key -n C-Tab next-window
                  bind-key -n C-S-Tab previous-window

                  # Resurrect
                  set -g @resurrect-processes 'nvim:vim:fish:bash'

                  # General
      	    set-option -g status-style bg=default
                  set -g base-index 1
                  set -g pane-base-index 1
                  set -g allow-passthrough on
                  set -ga update-environment TERM
                  set -ga update-environment TERM_PROGRAM
    '';
  };
}
