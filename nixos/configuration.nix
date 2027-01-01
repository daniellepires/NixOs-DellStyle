{ config, pkgs, ... }:

{
  imports = [ 
 ./hardware-configuration.nix
 <home-manager/nixos>
];

#programs >w<

nixpkgs.config.allowUnfree = true;

#time zone
time.timeZone = "America/Sao_Paulo";

#home manager stuff :)
home-manager.users.dell = { pkgs, ... }: {
 home.stateVersion = "26.05";
 home.packages = [
  ];
};

#xfce
services.xserver.enable = true;
services.xserver.desktopManager.xfce.enable = true;
services.displayManager.defaultSession = "xfce";

#apps (u.u)
 environment.systemPackages = with pkgs; [
 kitty
 firefox
 git
 geany
 python313
 fastfetch
 localsend
 libresprite
 pavucontrol
 
 ];

programs.steam.enable = true;
nixpkgs.config.allowNonFree = true;

#wifi >(o.o)<
networking.networkmanager.enable = true;

#fonts B)
fonts.packages = with pkgs; [
  nerd-fonts.space-mono
  nerd-fonts.droid-sans-mono
];

 
 programs.i3lock.enable = true;
 environment.pathsToLink = ["/libexec"];

#important !
   console.keyMap = "br-abnt2";
 
   boot.loader.systemd-boot.enable = true;
   boot.loader.efi.canTouchEfiVariables = true;
  
   users.users.dell = {
   isNormalUser = true;
   extraGroups = [ "wheel" ];
 
  };  
 system.stateVersion = "26.05"; 

}

