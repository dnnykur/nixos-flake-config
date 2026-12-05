{ pkgs, ... }:

{
  boot = {
    loader = {
      limine = {
        enable = true;
        efiSupport = true;
        maxGenerations = 10; # Terserah mau berapa banyak, 10 keliatan enak dan bagus di boot menu
        style = {
          wallpapers = []; # Biar boot menu kosong
          interface.branding = "Thinkpad X1 Carbon Gen 9 Boot menu"; # Terserah sih mau dikasih apa
        };
      };
      efi.canTouchEfiVariables = true;
      timeout = 0; # Menu boot disembunyikan; tahan tombol Space saat menyalakan untuk menampilkannya.
    };
    consoleLogLevel = 3;
    kernelPackages = pkgs.linuxPackages_latest; # Kalo mau ganti kernel dari sini
    kernelParams = [
      "quiet"
      "splash"
      "udev.log_level=3"
      "rd.systemd.show_status=false"
    ];
    plymouth = {
      enable = true;
      theme = "bgrt"; # Contoh lain "nixos-bgrt", muternya pake logo NixOS atau
      # Theme lain: "spinner", "breeze" (KDE), atau paket tema tambahan
      # lewat boot.plymouth.themePackages.
    };
  };
  # Punya gw pake zstd, setengah ram, dan prioritas 100. Kalo mau ganti silahkan
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
    priority = 100;
  };
}
