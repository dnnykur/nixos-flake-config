{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    curl
    htop
    fastfetch # Root antum butuh Fastfetch?
    pciutils
    usbutils
    nil
    nixd
    btop
  ];

  programs.steam = {
    enable = true;
  };
  # TODO: Refactor if needed
  services.flatpak.enable = true;
  programs.firefox.enable = true; # bisa dibikin user wide
  programs.virt-manager.enable = true;

  virtualisation.libvirtd = {
    enable = true;
    qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
  };
}
