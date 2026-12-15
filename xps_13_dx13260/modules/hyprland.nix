{ config, lib, pkgs, ... }:

{

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    raffi
    alacritty
    waybar
    brightnessctl
    hyprpaper
    hyprlock
    dunst # Notification
  ];
}

