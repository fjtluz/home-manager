{
  programs.fish = {
    enable = true;
    shellAliases = {
      cd = "z";
    };
    shellInitLast = builtins.concatStringsSep "\n" [
      "zoxide init fish | source" 
      "starship init fish | source"
    ];
  };
}
