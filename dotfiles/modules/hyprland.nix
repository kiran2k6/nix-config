{
  config,
  lib,
  pkgs,
  src,
  theme,
  ...
}:

let
  cfg = config.hyprland;
in
{

  options.hyprland = {
    enable = lib.mkEnableOption "Whether to configure hyprland for the user";
    startWaybar = lib.mkEnableOption "Whether to start waybar when hyprland is started";
  };

  config = lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        kitty.enable = lib.mkForce true;
        hjem = {
          packages = with pkgs; [
            bibata-cursors
            brightnessctl
            playerctl
            wl-clipboard
            hyprscreenshot
            nautilus
            hyprshutdown
          ];
          xdg.config.files = {
            "hypr/hyprland.lua".source = "${src}/hypr/hyprland.lua";
            "hypr/land/appearance.lua".source = "${src}/hypr/land/appearance.lua";
            "hypr/land/binds.lua".source = "${src}/hypr/land/binds.lua";
            "hypr/land/devices.lua".source = "${src}/hypr/land/devices.lua";
            "hypr/land/layout.lua".source = "${src}/hypr/land/layout.lua";
            "hypr/land/misc.lua".source = "${src}/hypr/land/misc.lua";
            "hypr/land/generated.lua".text = lib.mkMerge [
              ''
                hl.config({
                  general = {
                    col = {
                      active_border = "${theme.palette.primary}",
                      inactive_border = "${theme.palette.primary}55",
                      nogroup_border = "${theme.palette.secondary}55",
                      nogroup_border_active = "${theme.palette.secondary}"
                    },
                  },
                  group = {
                    col = {
                      border_active = "${theme.palette.secondary}",
                      border_inactive = "${theme.palette.secondary}55",
                      border_locked_active = "${theme.palette.base09}",
                      border_locked_inactive = "${theme.palette.base09}55",
                    },
                    groupbar = {
                      col = {
                        active = "${theme.palette.secondary}",
                        inactive = "${theme.palette.secondary}55",
                        locked_active = "${theme.palette.base09}",
                        locked_inactive = "${theme.palette.base09}55",
                      },
                    },
                  },
                })
              ''
              (lib.mkIf cfg.startWaybar ''
                hl.on("hyprland.start", function ()
                  hl.exec_cmd("waybar")
                end)
              '')
            ];
          };
        };
      }
      (lib.mkIf cfg.startWaybar {
        waybar.enable = true;
        hjem.packages = with pkgs; [
          waybar
        ];
      })
    ]
  );

}
