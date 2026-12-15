{
  ...
}:

{
  services = {
    displayManager.ly = {
      enable = true;
      x11Support = true;
    };
    pipewire = {
      enable = true;
      pulse.enable = true;
    };
  };
}
