{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.components.fonts;
in
{

  options.components.fonts = {
    defaults = lib.mkEnableOption "Whether to enable installation of default fonts";
    packages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [ pkgs.roboto ];
      description = "A list of font packages to install";
    };

  };

  config = {
    fonts = {
      enableDefaultPackages = cfg.defaults;
      packages = cfg.packages;
    };
  };

}
