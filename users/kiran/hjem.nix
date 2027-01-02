{
  inputs,
  username,
  ...
}:

{

  hjem = {
    clobberByDefault = true;
    extraModules = [
      inputs.hjem-impure.hjemModules.default
    ];
    users.${username} = {
      enable = true;
      user = username;
      directory = "/home/${username}";
    };
  };

  dotfiles.${username} = {
    helix = {
      enable = true;
      betterDefaults = true;
      nixSupport = true;
    };
    hyprland = {
      enable = true;
      startWaybar = true;
    };
    kitty.enable = true;
    fastfetch.enable = true;
    waybar.enable = true;
  };

}
