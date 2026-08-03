{ config, pkgs, ... }:

{
  home = {
    file.".config/nvim" = {
    # source = config.lib.file.mkOutOfStoreSymlink "../../../.config/nvim";
    source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.nix-dots/.config/nvim";
    # recursive = true;
    };

    packages = with pkgs; [
      tree-sitter
    ];
  };
}
