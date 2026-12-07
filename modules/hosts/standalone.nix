# On a non-NixOS Linux machine, after Nix is installed and this repo is at ~/Projects/nixos:
#   nix run home-manager/master -- switch -b backup --impure --flake ~/Projects/nixos#standalone
# Later:
#   hms
{ inputs, self, ... }:
let
  configDir = "/home/icedtea/Projects/nixos";
  # Address lives in private/git-email.nix, which is not published.
  emailFile = import ../../lib/private.nix "git-email.nix";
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
          programs.fish.shellAliases = {
            hms = "home-manager switch --impure --flake ~/Projects/nixos#standalone";
            d = "docker";
            dcud = "docker compose up -d";
            dcd = "docker compose down";
          };
        }
        // inputs.nixpkgs.lib.optionalAttrs (emailFile != null) {
          programs.git.settings.user.email = import emailFile;
        }
      )
    ];
  };
}
