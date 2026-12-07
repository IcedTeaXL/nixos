{ inputs, self, ... }:
let
  system = "x86_64-linux";
  configDir = "/home/icedtea/Projects/nixos";
  loadPrivate = import ../../lib/private.nix;
  hardware = loadPrivate "hardware-main.nix";
  boot = loadPrivate "boot.nix";
  requirePrivate =
    name: path:
    if path == null then
      throw "Missing private/${name}. Rebuild with: sudo nixos-rebuild switch --impure --flake ~/Projects/nixos"
    else
      path;
in
{
  flake.nixosConfigurations.main = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    modules = [
      (requirePrivate "hardware-main.nix" hardware)
      (requirePrivate "boot.nix" boot)
      {
        # Reflects original install; do not change:
        system.stateVersion = "26.05";
        networking.hostName = "main";
      }
      self.nixosModules.pc
      self.nixosModules.base
      self.nixosModules.users
      self.nixosModules.ssh-server
      self.nixosModules.ssh-client
      self.nixosModules.hosts
      self.nixosModules.hyprland
      self.nixosModules.gaming
      self.nixosModules.brave
      self.nixosModules.ollama
      inputs.home-manager.nixosModules.home-manager
      {
        environment.systemPackages = [ inputs.home-manager.packages.${system}.home-manager ];
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.backupFileExtension = "backup";
        home-manager.extraSpecialArgs = { inherit configDir; };
        home-manager.users.icedtea = {
          imports = [
            ../../home.nix
            self.homeModules.hyprland
            self.homeModules.gaming
            self.homeModules.crosshair
            self.homeModules.brave
            self.homeModules.neovim
            inputs.nix-index-database.homeModules.default
          ];
        };
      }
    ];
  };
}
