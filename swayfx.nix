{ config, pkgs, ... }:
{
  programs.sway = {
    enable = true;
#    package = pkgs.swayfx;
#    package = pkgs.swayfx.override {
#      isNixOS = true;
#    }; 
    wrapperFeatures.gtk = true;
    xwayland.enable = true;
    extraOptions = [ "--unsupported-gpu" ];
  };

  environment.sessionVariables = {
    WLR_DRM_NO_MODIFIERS = "1";
    WLR_DRM_NO_ATOMIC = "1";
    WLR_NO_HARDWARE_CURSORS = "1";
    WLR_RENDER_NO_EXPLICIT_SYNC = "1";
    WLR_EGL_NO_MODIFIERS = "1";

    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";

    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland;xcb";
  };

  environment.systemPackages = with pkgs; [
    waybar
    wofi
    mako
    swaylock-effects
    swayidle
    grim
    slurp
    wlogout
    playerctl
    polkit_gnome
    kitty
  ];

  security.polkit.enable = true;
  security.pam.services.swaylock = {};

  fonts.fontconfig.enable = true;


  environment.etc."sway/config.d/10-user.conf".text = ''
    # Applications
    bindsym Mod4+Return exec kitty
    bindsym Mod4+d exec wofi --show drun
    bindsym Mod4+e exec dolphin
    bindsym Mod4+b exec librewolf

    # Window management
    bindsym Mod4+q kill
    bindsym Mod4+v floating toggle

    # Focus
    bindsym Mod4+Left focus left
    bindsym Mod4+Right focus right
    bindsym Mod4+Up focus up
    bindsym Mod4+Down focus down

    # Move windows
    bindsym Mod4+Shift+Left move left
    bindsym Mod4+Shift+Right move right
    bindsym Mod4+Shift+Up move up
    bindsym Mod4+Shift+Down move down
  '';



}
