{ 
  description = "Home Manager configuration of fjtluz";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/release-25.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:nix-community/nixvim";
  };
  outputs = 
  { self, nixpkgs, home-manager, nixvim, ... }: 
  {
    homeModules.home = 
    { pkgs, self, ... }:
    {
      home.username = "fjtluz";
      home.homeDirectory = "/home/fjtluz";
      home.stateVersion = "25.11";

      home.packages = with pkgs; [
        ripgrep
        nodejs
        zoxide
        nerd-fonts.recursive-mono
        # LSPs
        typescript-language-server
        vscode-langservers-extracted
        nixd
        rust-analyzer
      ];

      xdg.enable = true;

      /*
         Configuration setup to allow openGL programs to work on non-nixos systems.

         To install, one must (HASH changes on setup):
         sudo /nix/store/HASH-non-nixos-gpu/bin/non-nixos-gpu-setup

         If systemd is unable to read non-nixos-gpu due to SELinux, try:
         cd /etc/systemd/system/
         sudo semanage fcontext -a -t systemd_unit_file_t 'non-nixos-gpu.service'
         sudo restorecon -v non-nixos-gpu.service

         To uninstall, one must:
         sudo rm /run/opengl-driver
         sudo systemctl disable --now non-nixos-gpu.service
         sudo rm /etc/systemd/system/non-nixos-gpu.service
       */
      targets.genericLinux = {
        enable = true;
        gpu.enable = true;
      };

      programs.home-manager.enable = true;

      imports = [
        nixvim.homeModules.nixvim
        (import ./programs { inherit pkgs self; })
      ];
    };

    homeConfigurations.fjtluz = home-manager.lib.homeManagerConfiguration {
      extraSpecialArgs = { inherit self; };
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      modules = [ 
        self.homeModules.home
      ];
    };
  };
}
