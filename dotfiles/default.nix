{
  config,
  lib,
  pkgs,
  theme,
  ...
}:

let
  modules = lib.filter (it: lib.hasSuffix ".nix" (toString it) && baseNameOf it != "default.nix") (
    lib.filesystem.listFilesRecursive ./modules
  );
  src = "${./src}";
in
{

  options.dotfiles = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submoduleWith {
        specialArgs = {
          inherit pkgs;
          inherit src;
          inherit theme;
        };
        modules = [
          {
            options.hjem = lib.mkOption {
              type = lib.types.deferredModule;
              default = { };
            };
          }
        ]
        ++ modules;
      }
    );
    default = { };
  };

  config.hjem.users = lib.mapAttrs (username: cfg: {
    imports = [ cfg.hjem ];
    impure = {
      enable = true;
      dotsDir = src;
      dotsDirImpure = "/home/${username}/nix/dotfiles/src";
    };
  }) config.dotfiles;

}
