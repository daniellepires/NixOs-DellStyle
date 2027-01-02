{ config, pkgs, ... }:

let
  # search my git repo
  meuRepo = pkgs.fetchFromGitHub {
    owner = "daniellepires";
    repo = "NixOs-DellStyle";
    rev = "master"; 
    hash = "sha256-8czdGPC9GbvuKfCYo5hcTbz/NDgRPIAP/WQqWKq2Hs8";
  };
in
{
  # Id
  home.username = "dell";
  home.homeDirectory = "/home/dell";
  home.stateVersion = "26.11"; 

  # allow unfree
  nixpkgs.config.allowUnfree = true;

  # my apps >W<
  home.packages = with pkgs; [
    kitty
    firefox
    git
    geany
    python313
    fastfetch
    localsend
    libresprite
    pavucontrol
    nerd-fonts.space-mono
    papirus-icon-theme
    graphite-cursors
  ];

  # cursor
  home.pointerCursor = {
    enable = true;
    name = "Graphite-Light";
    package = pkgs.graphite-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  # GTK (Nord) and papyrus
  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };
    theme = {
      name = "Nordic";
      package = pkgs.nordic;
    };
  };

  # fastfetch and kitty
  xdg.configFile = {
    "kitty".source = "${meuRepo}/kitty";
    "fastfetch".source = "${meuRepo}/fastfetch";
  };

  # home manager
  programs.home-manager.enable = true;
}