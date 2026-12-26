{
  config,
  lib,
  theme,
  ...
}:

let
  cfg = config.components.dconf;
in
{

  options.components.dconf = {
    enable = lib.mkEnableOption "Whether to enable dconf and configuring it's defaults";
    lockOptions = lib.mkEnableOption "Whether to lock all configured options";
    configureDefaults =
      lib.mkEnableOption "Whether to configure defaults like themes based on set options"
      // {
        default = true;
      };
    settings = lib.mkOption {
      type = lib.types.attrsOf lib.types.anything;
      default = { };
      description = "dconf settings, keyed by path";
    };
  };

  config = lib.mkIf cfg.enable {
    programs.dconf = {
      enable = true;
      profiles.user.databases = [
        {
          lockAll = cfg.lockOptions;
          settings = lib.mkMerge [

            cfg.settings

            (lib.mkIf cfg.configureDefaults {
              "org/gnome/desktop/interface" = {
                color-scheme = (if theme.variant == "dark" then "prefer-dark" else "default");
              };
            })

          ];
        }
      ];
    };
  };

}
