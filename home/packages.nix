{ pkgs, ... }:

{
  # Paket level user (aplikasi sistem tetap di modules/core/packages.nix)
  home.packages = with pkgs; [
    # CLI
    ripgrep
    fd
    bat
    jq
    tree
    unzip

    # GUI
    vesktop
    easyeffects
    mpv
    telegram-desktop
    brave
    protonplus
    libreoffice-qt
    zed-editor
  ];
  # Ini bisa user wide kalo mau
  # programs.firefox.enable = true;
}
