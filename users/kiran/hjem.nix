{
  username,
  ...
}:

{

  hjem = {
    clobberByDefault = true;
    users.${username} = {
      enable = true;
      user = username;
      directory = "/home/${username}";
    };
  };

  dotfiles.${username} = {
    hyprland.enable = true;
  };

}
