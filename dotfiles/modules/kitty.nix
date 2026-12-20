{
  config,
  lib,
  pkgs,
  src,
  theme,
  ...
}:

let
  cfg = config.kitty;
in
{

  options.kitty = {
    enable = lib.mkEnableOption "Whether to configure kitty for the user";
  };

  config.hjem = lib.mkIf cfg.enable {
    packages = with pkgs; [
      kitty
      jetbrains-mono
      nerd-fonts.jetbrains-mono
    ];
    xdg.config.files = {
      "kitty/kitty.conf".source = "${src}/kitty/kitty.conf";
      "kitty/themes/default.conf".text = ''
        # Kitty window border colors
        active_border_color     ${theme.palette.base07}
        inactive_border_color   ${theme.palette.base04}
        bell_border_color       ${theme.palette.base0A}

        background ${theme.palette.base00}
        foreground ${theme.palette.base05}
        selection_background ${theme.palette.base06}
        selection_foreground ${theme.palette.base00}

        # OS Window titlebar colors
        wayland_titlebar_color system
        macos_titlebar_color system

        # Tab bar colors
        active_tab_foreground   ${theme.palette.base11}
        active_tab_background   ${theme.palette.primary}
        inactive_tab_foreground ${theme.palette.base05}
        inactive_tab_background ${theme.palette.base10}
        tab_bar_background      ${theme.palette.base11}

        # Colors for marks (marked text in the terminal)
        mark1_foreground ${theme.palette.base00}
        mark1_background ${theme.palette.primary}
        mark2_foreground ${theme.palette.base00}
        mark2_background ${theme.palette.secondary}
        mark3_foreground ${theme.palette.base00}
        mark3_background ${theme.palette.base16}

        # The 16 terminal colors

        # black
        color0 ${theme.palette.base01}
        color8 ${theme.palette.base03}

        # red
        color1 ${theme.palette.base08}
        color9 ${theme.palette.base12}

        # green
        color2  ${theme.palette.base0B}
        color10 ${theme.palette.base14}

        # yellow
        color3  ${theme.palette.base0A}
        color11 ${theme.palette.base0A}

        # blue
        color4  ${theme.palette.base0D}
        color12 ${theme.palette.base16}

        # magenta
        color5  ${theme.palette.base0E}
        color13 ${theme.palette.base17}

        # cyan
        color6  ${theme.palette.base0C}
        color14 ${theme.palette.base15}

        # white
        color7  ${theme.palette.base06}
        color15 ${theme.palette.base05}
      '';
    };
  };

}
