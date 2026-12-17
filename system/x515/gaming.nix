{
  pkgs,
  ...
}:

let
  lutris = pkgs.lutris.override {
    extraPkgs = pkgs: [
      pkgs.winetricks
      pkgs.wineWow64Packages.stable
    ];
  };
in
{

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs = {
    gamemode = {
      enable = true;
    };
  };

  environment.systemPackages =
    with pkgs;
    [
      umu-launcher
    ]
    ++ [
      lutris
    ];

}
