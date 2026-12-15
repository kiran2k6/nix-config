{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    sbctl
    nixd
    nixfmt
    helix

    fastfetch
    kitty
    rofi
    nautilus
  ];
}
