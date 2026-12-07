{ config, pkgs, inputs, ... }:
{
  imports = [
    inputs.noctalia.nixosModules.default
  ];

  programs.niri.enable = true;
  programs.xwayland.enable = true;
  services.displayManager.defaultSession = "niri";

  programs.noctalia.enable = true;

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
