{ config, pkgs, ...}:

{

  imports = [
    ../apps/nvim/lua
    ../apps/shells
    ../apps/tmux.nix
  ];

  home.sessionVariables = {
    EDITOR = "neovim";
  };

  home.packages = with pkgs; [
    # ags
    cmatrix
    discord
    # eww
    helix
    opencode
    peaclock
    proton-vpn
    # nodePackages.peerflix
    tty-clock
    # nodePackages_latest.webtorrent-cli

    # (builtins.getFlake "github:0xc000022070/zen-browser-flake").packages.${builtins.currentSystem}.default
  ];

  programs.btop.enable = true;
  programs.kitty.enable = true;
  programs.wezterm.enable = true;

}
