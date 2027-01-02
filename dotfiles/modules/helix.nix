{
  config,
  lib,
  pkgs,
  src,
  ...
}:

let
  cfg = config.helix;
in
{

  options.helix = {
    enable = lib.mkEnableOption "Whether to enable and configure helix for the user";
    betterDefaults = lib.mkEnableOption "Whether to install a few LSPs that can be used for general files such as JSON or TOML";
    nixSupport = lib.mkEnableOption "Whether to enable nix support in the editor";
  };

  config.hjem = lib.mkIf cfg.enable {
    packages = lib.mkMerge [
      (with pkgs; [
        helix
      ])
      # core LSP and formatter packages
      (lib.mkIf cfg.betterDefaults (
        with pkgs;
        [
          vscode-json-languageserver
          lua-language-server
          markdown-oxide
          taplo
          yaml-language-server
        ]
      ))
      # nix LSP and formatter packages
      (lib.mkIf cfg.nixSupport (
        with pkgs;
        [
          nixd
          nixfmt
        ]
      ))
    ];
    xdg.config.files = {
      "helix/config.toml".source = "${src}/helix/config.toml";
    };
  };

}
