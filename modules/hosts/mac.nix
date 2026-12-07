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
          programs.fish.shellAliases = {
            hms = "home-manager switch --flake ~/Projects/nixos#mac";
            # The old command name. The package only installs nvim.
            neovim = "nvim";
          };
          # Kitty starts this Fish directly. That skips ~/.zshrc, and a GUI
          # app does not get Nix's PATH, so nvim, grok, and fastfetch were missing.
          programs.fish.shellInit = ''
            fish_add_path --prepend --move $HOME/.grok/bin $HOME/.local/bin $HOME/.nix-profile/bin /nix/var/nix/profiles/default/bin
          '';
        }
      )
    ];
  };
}
