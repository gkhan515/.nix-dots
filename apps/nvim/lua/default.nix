{ config, pkgs, ... }:

{
  home = {
    file.".config/nvim" = {
    source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.nix-dots/.config/nvim";
    };

    packages = with pkgs; [
      gcc
      tree-sitter
    ];
  };
}
