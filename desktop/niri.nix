{ config, pkgs, ... }:
{
programs.niri.enable = true;
programs.xwayland.enable = true;
services.displayManager.defaultSession = "niri";

environment.systemPackages = with pkgs; [
  kitty
  fuzzel
  waybar
  mako
  swaybg
  swaylock
  brightnessctl
  playerctl
  wl-clipboard
  xwayland-satellite
];
}
