# The laptop host stays commented out until there is a NixOS laptop to install
# it on. import-tree evaluates every file under modules/, including when
# building main, so this file still has to contain one real expression.
{ ... }:
{ }

# { inputs, self, ... }:
# let
#   system = "x86_64-linux";
#   configDir = "/home/icedtea/Projects/nixos";
#   hardware = import ../../lib/private.nix "hardware-laptop.nix";
# in
# {
#   flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
#     inherit system;
#     modules = [
#       (if hardware == null then { } else hardware)
#       {
#         # Reflects original install; do not change:
#         system.stateVersion = "26.05";
#         networking.hostName = "laptop";
#       }
#       self.nixosModules.pc
#       self.nixosModules.base
#       self.nixosModules.users
#       self.nixosModules.ssh-client
#       self.nixosModules.hosts
#       self.nixosModules.brightness
#       self.nixosModules.hyprland
#       self.nixosModules.plasma
#       self.nixosModules.brave
#       inputs.home-manager.nixosModules.home-manager
#       {
#         environment.systemPackages = [ inputs.home-manager.packages.${system}.home-manager ];
#         home-manager.useGlobalPkgs = true;
#         home-manager.useUserPackages = true;
#         home-manager.backupFileExtension = "backup";
#         home-manager.extraSpecialArgs = { inherit configDir; };
#         home-manager.users.x0lie = {
#           imports = [
#             ../../home.nix
#             self.homeModules.hyprland
#             self.homeModules.plasma
#             self.homeModules.brightness
#             self.homeModules.brave
#             self.homeModules.neovim
#             inputs.nix-index-database.homeModules.default
#           ];
#         };
#       }
#     ];
#   };
# }
