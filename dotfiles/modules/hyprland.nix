{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.hyprland;
in
{

  options.hyprland = {
    enable = lib.mkEnableOption "Whether to configure hyprland for the user";
  };

  config.hjem = lib.mkIf cfg.enable {
    packages = with pkgs; [
      bibata-cursors
    ];
    xdg.config.files = {
      "hypr/test.txt".text = "test text";
    };
  };

}
