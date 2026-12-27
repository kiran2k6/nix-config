{
  config,
  lib,
  pkgs,
  src,
  ...
}:
let
  cfg = config.fastfetch;
in
{

  options.fastfetch = {
    enable = lib.mkEnableOption "Whether to enable and configure fastfetch for the user";
  };

  config.hjem = lib.mkIf cfg.enable {
    packages = with pkgs; [
      fastfetch
    ];
    xdg.config.files = {
      "fastfetch/config.jsonc".source = "${src}/fastfetch/config.jsonc";
      "fastfetch/image".source = "${src}/fastfetch/image.png";
    };
  };

}
