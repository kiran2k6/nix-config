{
  config,
  lib,
  pkgs,
  src,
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
      brightnessctl
      playerctl
      wl-clipboard
    ];
    xdg.config.files = {
      "hypr/hyprland.lua".source = "${src}/hypr/hyprland.lua";
    };
  };

}
