# On the Mac, after Nix is installed and this repo is at ~/Projects/nixos:
#   nix run home-manager/master -- switch -b backup --flake ~/Projects/nixos#mac
# Later:
#   hms
{ inputs, self, ... }:
let
  configDir = "/Users/tank/Projects/nixos";
in
{
  flake.homeConfigurations.mac = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = inputs.nixpkgs.legacyPackages.aarch64-darwin;
    extraSpecialArgs = {
      inherit configDir;
    };
    modules = [
      self.homeModules.neovim
      self.homeModules.terminal
      (
        { ... }:
        {
          home.username = "tank";
          home.homeDirectory = "/Users/tank";
          home.stateVersion = "26.05";
          programs.fish.shellAliases.hms = "home-manager switch --flake ~/Projects/nixos#mac";
        }
      )
    ];
  };
}
