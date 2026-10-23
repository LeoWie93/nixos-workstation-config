{
  config,
  pkgs,
  ...
}:
{

  security.polkit.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  services.hypridle.enable = true;
  systemd.user.services.hypridle.path = with pkgs; [
    brightnessctl
  ];

  systemd.packages = with pkgs; [
    hyprpolkitagent
  ];

  systemd.user.services.hyprpolkitagent.wantedBy = [
    "graphical-session.target"
  ];

  environment.systemPackages = with pkgs; [
    wofi
    ghostty

    hyprlock
    hyprshutdown
    brightnessctl

    socat
    solaar
    noctalia
    networkmanagerapplet

    wl-clipboard
  ];

  #Thunar
  programs.thunar.enable = true;
  programs.thunar.plugins = with pkgs; [
    thunar-volman
    thunar-archive-plugin
  ];
  services.gvfs.enable = true;
  services.tumbler.enable = true; # Thumbnail support for images
}
