{ config, pkgs, ... }:

{
  users.groups.homelab = {};
  users.users.gkhan.extraGroups = [ "homelab" ];

  systemd.tmpfiles.rules = [
    "d /srv/movies-and-shows/movies 2770 root homelab -"
    "d /srv/movies-and-shows/shows 2770 root homelab -"
  ];

  services = {
    jellyfin = {
      enable = true;
      openFirewall = true;
      user = "gkhan";
    };

    prowlarr = {
      enable = true;
      openFirewall = true;
    };

    qbittorrent = {
      enable = true;
      user = "gkhan";
    };

    radarr = {
      enable = true;
      openFirewall = true;
      user = "gkhan";
    };

    sonarr = {
      enable = true;
      openFirewall = true;
      user = "gkhan";
    };
  };
}
