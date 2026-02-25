{ pkgs, self, ... }:
let
  shell_bin = "${pkgs.fish}/bin/fish";
  assets_path = "share/icons/hicolor/scalable/apps";
in
  {
  imports = 
    [
      (import ./nixvim { inherit self; })
      (import ./alacritty.nix { inherit pkgs shell_bin assets_path; })
      (import ./rofi.nix { inherit pkgs assets_path; })
      (import ./obs.nix { inherit pkgs assets_path; })
      ./git.nix
      ./fish.nix
      ./starship.nix
    ];
}
