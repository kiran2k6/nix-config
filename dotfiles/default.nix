{
  config,
  lib,
  pkgs,
  ...
}:

let
  modules = lib.filter (it: lib.hasSuffix ".nix" (toString it) && baseNameOf it != "default.nix") (
    lib.filesystem.listFilesRecursive ./modules
  );
in
{

  options.dotfiles = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submoduleWith {
        specialArgs = { inherit pkgs; };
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

  config.hjem.users = lib.mapAttrs (_: user: { imports = [ user.hjem ]; }) config.dotfiles;

}
