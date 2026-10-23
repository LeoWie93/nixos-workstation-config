{
  pkgs,
  zen-browser,
  ...
}:
{
  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  programs.direnv.enable = true;

  boot.supportedFilesystems = [ "nfs" ];

  # NetBird's UI creates a generic autostart entry for lwi; remove it on boot.
  systemd.tmpfiles.rules = [
    "r /home/lwi/.config/autostart/netbird.desktop"
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "firefox-esr-140-bin-unwrapped-140.17.0esr" # because of zotero
  ];

  users.users."lwi" = {
    isNormalUser = true;
    description = "lwi";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      atuin
      antigravity-cli
      bitwarden-desktop
      codex
      grim
      librewolf
      mpv
      obsidian
      # python314Packages.jupyterlab
      slurp
      starship
      signal-desktop
      swappy
      tesseract
      typst
      vesktop
      vscode-fhs
      yaak
      (pkgs.zathura.override { plugins = with pkgs.zathuraPkgs; [ zathura_pdf_mupdf ]; })
      zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      zotero

      # Programming
      jetbrains.idea
      neovim

      # Languages
      lua
      nodejs_26
      jdk25
      gradle
      (python3.withPackages (
        ps: with ps; [
          dbus-python
        ]
      ))
    ];
  };

  fileSystems."/home/lwi/Documents/fhnw_mount/modules" = {
    device = "//fs.edu.ds.fhnw.ch/data";
    fsType = "cifs";

    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
      "soft"
      "uid=lwi"
      "gid=users"
      "credentials=/etc/fhnw-smb-credentials"
      "iocharset=utf8"
      "vers=3.0"
    ];
  };

  fileSystems."/home/lwi/Documents/fhnw_mount/context" = {
    device = "//fs.edu.ds.fhnw.ch/e_18_data11";
    fsType = "cifs";

    options = [
      "x-systemd.automount"
      "noauto"
      "x-systemd.idle-timeout=60"
      "x-systemd.device-timeout=5s"
      "x-systemd.mount-timeout=5s"
      "soft"
      "uid=lwi"
      "gid=users"
      "credentials=/etc/fhnw-smb-credentials"
      "iocharset=utf8"
      "vers=3.0"
    ];
  };
}
