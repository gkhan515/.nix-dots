{ config, pkgs, ...}:

{
  imports = [
  ];

  environment.systemPackages = with pkgs; [
    firefox
    git
    htop
    home-manager
    killall
    mpv
    neovim
    ntfs3g
    pavucontrol
    python3
    wezterm
    yt-dlp
    zathura
  ];

  hardware.brillo.enable = true;
}
