{
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./power.nix
    ../../desktop.nix
    ../../programming/editor-pkgs.nix
    ../../networking/netbird.nix
    ../../networking/tailscale.nix
    ../../networking/homelab-config.nix
    ../../networking/fhnw-cifs-share.nix
    ../../users/lwi.nix
    #../../virtualisation/docker.nix
    ../../virtualisation/podman.nix
    ../../virtualisation/container.nix
    ../../devops_cloud/software.nix
  ];

  # Btrfs mount optimizations (overlaid onto hardware-configuration.nix)
  fileSystems."/".options = [
    "compress=zstd"
    "noatime"
  ];
  fileSystems."/home".options = [
    "compress=zstd"
    "noatime"
  ];
  fileSystems."/nix".options = [
    "compress=zstd"
    "noatime"
  ];

  # Nix configuration
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  services.btrfs.autoScrub = {
    enable = true;
    interval = "monthly";
    fileSystems = [ "/" ];
  };

  # Allow unfree (proprietary) packages/software
  nixpkgs.config.allowUnfree = true;

  # Bootloader & Kernel
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.resumeDevice = "/dev/disk/by-uuid/4922f3ce-818a-437f-9762-81fc2b410bd8";
  boot.supportedFilesystems = [ "nfs" ];

  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "2h";
    HibernateOnACPower = true;
  };

  # Networking / Wireless
  networking.hostName = "prospero";
  networking.networkmanager.enable = true;

  services.resolved = {
    enable = true;
    settings.Resolve.MulticastDNS = false;
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
    settings.General = {
      # "bredr" disables BLE. Kept intentionally for Apple AirPods Pro 2
      # compatibility (prevents BlueZ LE Audio/GATT handshake drops).
      ControllerMode = "bredr";
    };
  };
  services.blueman.enable = true;

  # Locale
  time.timeZone = "Europe/Zurich";
  i18n.defaultLocale = "en_GB.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_CH.UTF-8";
    LC_IDENTIFICATION = "de_CH.UTF-8";
    LC_MEASUREMENT = "de_CH.UTF-8";
    LC_MONETARY = "de_CH.UTF-8";
    LC_NAME = "de_CH.UTF-8";
    LC_NUMERIC = "de_CH.UTF-8";
    LC_PAPER = "de_CH.UTF-8";
    LC_TELEPHONE = "de_CH.UTF-8";
    LC_TIME = "de_CH.UTF-8";
  };

  # Configure console keymap "swiss german"
  console.keyMap = "sg";

  # Printing
  services.printing.enable = true;

  # Sound with PipeWire
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Thunderbolt
  services.hardware.bolt.enable = true;

  # Security
  services.gnome.gnome-keyring.enable = true;

  # Aliases
  environment.shellAliases = {
    ll = "ls -lah --color";
    intellij = "idea . & disown";
  };

  environment.systemPackages = with pkgs; [
    acpi
    bat
    btop
    bibata-cursors
    fd
    fzf
    git
    gnumake
    jq
    pavucontrol
    ripgrep
    stow
    tmux
    unzip
    vim
    wget
  ];

  fonts.enableDefaultPackages = true;
  fonts.enableGhostscriptFonts = true;

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.droid-sans-mono
    nerd-fonts.liberation
    nerd-fonts.jetbrains-mono
    atkinson-hyperlegible-next
  ];

  system.stateVersion = "26.05";
}
