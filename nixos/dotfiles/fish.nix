{ pkgs, ... }:

{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      	    set -U fish_greeting ""

      	    starship init fish | source
      	    fzf --fish | source
      	    zoxide init fish | source

      	    set -gx EDITOR nvim
      	    set -gx VISUAL nvim
      	    set -gx SUDO_EDITOR nvim

      	    set -g fish_history fish
      # Rose pine moon
      	    set -g fish_color_normal e0def4
      	    set -g fish_color_command c4a7e7
      	    set -g fish_color_keyword 9ccfd8
      	    set -g fish_color_quote f6c177
      	    set -g fish_color_redirection 3e8fb0
      	    set -g fish_color_end 908caa
      	    set -g fish_color_error eb6f92
      	    set -g fish_color_param ea9a97
      	    set -g fish_color_comment 908caa
      # set -g fish_color_match --background=brblue
      	    set -g fish_color_selection --reverse
      # set -g fish_color_history_current --bold
      	    set -g fish_color_operator e0def4
      	    set -g fish_color_escape 3e8fb0
      	    set -g fish_color_autosuggestion 908caa
      	    set -g fish_color_cwd ea9a97
      # set -g fish_color_cwd_root red
      	    set -g fish_color_user f6c177
      	    set -g fish_color_host 9ccfd8
      	    set -g fish_color_host_remote c4a7e7
      	    set -g fish_color_cancel e0def4
      	    set -g fish_color_search_match --background=232136
      	    set -g fish_color_valid_path

      # Pager color variables
      # https://fishshell.com/docs/current/interactive.html#pager-color-variables

      	    set -g fish_pager_color_progress ea9a97
      	    set -g fish_pager_color_background --background=2a273f
      	    set -g fish_pager_color_prefix 9ccfd8
      	    set -g fish_pager_color_completion 908caa
      	    set -g fish_pager_color_description 908caa
      	    set -g fish_pager_color_secondary_background
      	    set -g fish_pager_color_secondary_prefix
      	    set -g fish_pager_color_secondary_completion
      	    set -g fish_pager_color_secondary_description
      	    set -g fish_pager_color_selected_background --background=393552
      	    set -g fish_pager_color_selected_prefix 9ccfd8
      	    set -g fish_pager_color_selected_completion e0def4
      	    set -g fish_pager_color_selected_description e0def4

      # Custom color variables

      	    set -g fish_color_subtle 908caa
      	    set -g fish_color_text e0def4
      	    set -g fish_color_love eb6f92
      	    set -g fish_color_gold f6c177
      	    set -g fish_color_rose ea9a97
      	    set -g fish_color_pine 3e8fb0
      	    set -g fish_color_foam 9ccfd8
      	    set -g fish_color_iris c4a7e7
      	    set -g fish_color_base 232136'';

    shellAliases = {
      cd = "z";

      # Long views
      ls = "eza -1 --header --group-directories-first --icons=auto";
      l = "eza -l --header --group-directories-first --icons=auto --color=auto";
      ll = "eza -l --header --group-directories-first --icons=auto --color=auto";
      la = "eza -la --header --group-directories-first --icons=auto --color=auto";
      lm = "eza -l --sort=modified --reverse --header --group-directories-first --icons=auto --color=auto";

      # Compact and specialist views
      l1 = "eza --oneline --group-directories-first --icons=auto --color=auto";
      tree = "eza --tree --level=2 --group-directories-first --icons=auto --color=auto";
    };
  };
}
