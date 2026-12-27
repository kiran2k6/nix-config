{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.features.zsh;
in
{

  options.features.zsh = {
    enable = lib.mkEnableOption "Whether to enable and configure zsh's defaults";
    historyFile = lib.mkOption {
      type = lib.types.str;
      default = "$HOME/.zsh_history";
      description = "Location of zsh's history file";
    };
    maxHistory = lib.mkOption {
      type = lib.types.int;
      default = 2000;
      description = "Maximum history to retain in zsh";
    };
    options = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "List of zsh options to set";
    };
    substringSearching = lib.mkEnableOption "Whether to enable substring searching, not the fastest";
    suggestions = lib.mkEnableOption "Whether to enable auto suggest in the shell as typing" // {
      default = true;
    };
    syntaxHighlighting = lib.mkEnableOption "Whether to enable syntax highlighting in the shell" // {
      default = true;
    };
  };

  config = lib.mkIf cfg.enable {
    programs.zsh = {
      enable = lib.mkForce true;
      enableBashCompletion = true;
      enableCompletion = true;
      enableGlobalCompInit = true;
      enableLsColors = true;
      histFile = cfg.historyFile;
      histSize = cfg.maxHistory;
      autosuggestions = {
        enable = cfg.suggestions;
        async = true;
        strategy = [
          "completion"
          "match_prev_cmd"
          "history"
        ];
      };
      interactiveShellInit = lib.mkMerge [
        ''
          # emacs binds
          bindkey -e

          # Move cursor to beginning and end of line
          bindkey "\e[5~" beginning-of-line         # Page Up
          bindkey "\e[6~" end-of-line               # Page Down
          # Delete characters and words
          bindkey "^[[3~" delete-char               # DEL
          bindkey '^H' backward-kill-word           # Ctrl+Backspace (delete word backwards)
          bindkey '^[[3;5~' kill-word               # Ctrl+Delete (delete word forwards)
          # Move cursor forward and backward one word at a time
          bindkey "^[[1;5C" forward-word            # CTRL+ARROW_RIGHT
          bindkey "^[[1;5D" backward-word           # CTRL+ARROW_LEFT
          # Undo and redo changes
          bindkey "^Z" undo                         # CTRL+Z
          bindkey "^Y" redo                         # CTRL+Y

          # tells zsh to ignore case when completing commands or filenames.
          zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

          # ctrl-left/right and ctrl-bspc will limit here
          WORDCHARS='*?_-.[]~=&;!$%^(){}<>|'
        ''
        (lib.mkIf cfg.substringSearching ''
          source ${pkgs.zsh-history-substring-search}/share/zsh-history-substring-search/zsh-history-substring-search.zsh # ???

          bindkey "''${key[Up]}" history-substring-search-up
          bindkey "''${key[Down]}" history-substring-search-down
        '')
      ];
      syntaxHighlighting = {
        enable = cfg.syntaxHighlighting;
        highlighters = [
          "main"
          "pattern"
          "root"
          "line"
        ];
        patterns = {
          "rm -rf *" = "fg:red";
        };
      };
      setOptions = [
        # Do not require a leading '.' in a filename to be matched explicitly.
        "GLOB_DOTS"
        # History
        "EXTENDED_HISTORY"
        "HIST_EXPIRE_DUPS_FIRST"
        "HIST_FIND_NO_DUPS"
        "HIST_SAVE_NO_DUPS"
        "SHARE_HISTORY"
        # Input/Output
        "RM_STAR_WAIT"
        # ZLE
        "EMACS"
      ]
      ++ cfg.options;
      shellAliases = {
        grep = "${lib.getExe pkgs.ripgrep}";
        rg = "${lib.getExe pkgs.ripgrep}";

        cat = "${lib.getExe pkgs.bat}";
        bat = "${lib.getExe pkgs.bat}";

        l = "ls -AGghl";

        c = "clear";
        q = "exit";
        ":q" = "exit";
      };
    };
  };

}
