{
  config,
  lib,
  ...
}:

let
  cfg = config.features.starship;
in
{

  options.features.starship = {
    enable = lib.mkEnableOption "Whether to enable and configure starship with defaults";
    withBash = lib.mkEnableOption "Whether to enable starship with bash";
    withZsh = lib.mkEnableOption "Whether to enable starship with zsh";
  };

  config = lib.mkIf cfg.enable {
    programs.starship = {
      enable = true;
      enableBashIntegration = cfg.withBash;
      enableZshIntegration = cfg.withZsh;
    };
  };

}
