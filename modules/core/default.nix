{ ... }:

{
  imports = [
    ./boot.nix
    ./nix.nix
    ./locale.nix
    ./networking.nix
    ./users.nix
    ./packages.nix
    ./nix-ld.nix
  ];
}
