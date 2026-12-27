{
  config,
  lib,
  pkgs,
  src,
  theme,
  ...
}:

let
  cfg = config.waybar;
in
{

  options.waybar = {
    enable = lib.mkEnableOption "Whether to configure and enable waybar for the user";
  };

  config.hjem = lib.mkIf cfg.enable {
    packages = with pkgs; [
      waybar
    ];
    xdg.config.files = {
      "waybar/config.jsonc".source = "${src}/waybar/config.jsonc";
      "waybar/style.css".source = "${src}/waybar/style.css";
      "waybar/colors.css".text = ''
        @define-color background ${theme.palette.base00};
        @define-color foreground ${theme.palette.base05};
        @define-color primary ${theme.palette.primary};
        @define-color secondary ${theme.palette.secondary};

        @define-color base08 ${theme.palette.base08};
        @define-color base09 ${theme.palette.base09};
      '';
    };
  };

}
