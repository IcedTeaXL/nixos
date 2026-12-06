# On a non-NixOS Linux machine, after Nix is installed and this repo is at ~/Projects/nixos:
#   nix run home-manager/master -- switch -b backup --flake ~/Projects/nixos#standalone
# Later:
#   hms
{ inputs, self, ... }:
let
  configDir = "/home/icedtea/Projects/nixos";
in
{
  flake.homeConfigurations.standalone = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
    extraSpecialArgs = {
      inherit configDir;
    };
    modules = [
      self.homeModules.neovim
      self.homeModules.terminal
      (
        { ... }:
        {
          targets.genericLinux.enable = true;
          home.username = "icedtea";
          home.homeDirectory = "/home/icedtea";
          home.stateVersion = "26.05";
          programs.fish.shellAliases.hms = "home-manager switch --flake ~/Projects/nixos#standalone";
        }
      )
    ];
  };
}
