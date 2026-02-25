{ pkgs, assets_path, ... }:
{
  xdg.desktopEntries.obs = {
    name = "OBS Studio";
    comment = "Free and Open Source Streaming/Recording Software";
    exec = "${pkgs.obs-studio}/bin/obs";
    icon = "${pkgs.obs-studio}/${assets_path}/com.obsproject.Studio.svg"; 
    type = "Application";
    categories = ["AudioVideo" "Recorder"];
  };
  programs.obs-studio = {
    enable = true;
  };
}
