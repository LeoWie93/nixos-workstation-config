{
  pkgs,
  zen-browser,
  primaryUser,
  ...
}:
{
  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.direnv.enable = true;

  nixpkgs.config.permittedInsecurePackages = [
    "firefox-esr-140-bin-unwrapped-140.17.0esr" # because of zotero
  ];

  users.users.${primaryUser} = {
    isNormalUser = true;
    description = primaryUser;
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      atuin
      antigravity-cli
      ani-cli
      bitwarden-desktop
      bruno
      codex
      fastfetch
      grim
      librewolf
      ladybird
      mpv
      (obsidian.override { electron = electron-bin; })
      # python314Packages.jupyterlab
      slurp
      starship
      signal-desktop
      swappy
      tesseract
      typst
      vesktop
      vscode-fhs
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
}
