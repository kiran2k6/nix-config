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
      "hypr/land/appearance.lua".source = "${src}/hypr/land/appearance.lua";
      "hypr/land/binds.lua".source = "${src}/hypr/land/binds.lua";
      "hypr/land/devices.lua".source = "${src}/hypr/land/devices.lua";
      "hypr/land/misc.lua".source = "${src}/hypr/land/misc.lua";
    };
  };

}
