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
  };

  config = lib.mkIf cfg.enable {
    programs.starship = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
    };
  };

}
