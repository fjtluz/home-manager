{ pkgs, assets_path, ... }:
{
  xdg.desktopEntries.rofi = {
    name = "Rofi";
    exec = "${pkgs.rofi}/bin/rofi";
    icon = "${pkgs.rofi}/${assets_path}/rofi.svg";
  };
  programs.rofi = {
    enable = true;
    theme = "everforest";
  };
}
