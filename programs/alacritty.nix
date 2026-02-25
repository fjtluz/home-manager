{ pkgs, assets_path, shell_bin, ... }:
let 
  alacritty_path = "${pkgs.alacritty}";
  font_path = "${pkgs.nerd-fonts.recursive-mono}";
  font_name = "RecMonoCasualNerdFont";
in
{
  xdg.desktopEntries.Alacritty = {
    name = "Alacritty";
    exec = "${alacritty_path}/bin/alacritty";
    icon = "${alacritty_path}/${assets_path}/Alacritty.svg";
    categories = [ "System" "TerminalEmulator" ];
    genericName = "Terminal";
    comment = "A fast, cross-platform, OpenGL terminal emulator";
  };
  programs.alacritty = {
    enable = true;
    theme = "everforest_dark";
    settings = { 
      terminal.shell = shell_bin;
      font.normal = {
        family = font_name;
        style = "Regular";
      };
    };
  };
}
