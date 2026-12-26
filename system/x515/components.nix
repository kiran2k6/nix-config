{
  pkgs,
  ...
}:

{

  components = {
    dconf = {
      enable = true;
      lockOptions = true;
      configureDefaults = true;
      settings = {
        "/org/gnome/desktop/interface" = {
          font-name = "IBM Plex Sans 11";
          document-font-name = "IBM Plex Sans 12";
          monospace-font-name = "JetbrainsMono NF 11";
        };
      };
    };
    fonts = {
      defaults = true;
      packages = with pkgs; [
        ibm-plex
        jetbrains-mono
        nerd-fonts.jetbrains-mono
      ];
    };
  };
}
