{ self, ... }:
{
  programs.nixvim = {
    enable = true;
    colorschemes.everforest = {
      enable = true;
      settings = {
        colors_override =
        {
          bg0 = [ "#1C1C1C" "235" ];
        };
      };
    };

    keymapsOnEvent = {
      InsertEnter = [
        {
          key = "<Alt-j>";
          action = "<Left>";
        }
      ];
    };
    opts = {
      tabstop = 2;
      shiftwidth = 2;
      expandtab = true;
      softtabstop = 2;
    };

    viAlias = true;
    vimAlias = true;

    plugins.fidget.enable = true;
    plugins.lsp.enable = true;
    plugins.lsp.servers.nixd = {
      enable = true;
      settings =
      let
        flake = ''(builtins.getFlake "${self}")'';
        hmOptions = "${flake}.homeConfigurations.fjtluz.options";
      in
      {
        formatting = {
          command = [ "nixfmt" ];
        };
        options = {
          home-manager.expr = hmOptions;
          nixvim.expr = "${hmOptions}.programs.nixvim.type.getSubOptions [ ]";
        };
      };
    };

    plugins.lsp.servers.ts_ls = {
      enable = true;
    };

    lsp = {
      keymaps = [ 
      { key = "gd"; lspBufAction = "definition"; } 
      ];
    };

    plugins.web-devicons.enable = true;
    plugins.treesitter = {
      enable = true;
      settings = {
        indent.enable = true;
      };
    };
  };

  imports = [
    ./plugins
  ];
}
