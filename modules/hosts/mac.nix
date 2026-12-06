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
      (
        {
          config,
          pkgs,
          ...
        }:
        {
          nix.package = pkgs.nix;
          nix.settings.experimental-features = [
            "nix-command"
            "flakes"
          ];

          programs.home-manager.enable = true;
          home.username = "tank";
          home.homeDirectory = "/Users/tank";
          home.stateVersion = "26.05";

          home.packages = with pkgs; [
            fastfetch
            gh
          ];

          # macOS apps do not see fonts that live only in the Nix store.
          home.file."Library/Fonts/JetBrainsMonoNerdFont".source =
            "${pkgs.nerd-fonts.jetbrains-mono}/share/fonts/truetype/NerdFonts/JetBrainsMono";

          programs.git = {
            enable = true;
            settings = {
              user.name = "IcedTeaXL";
              user.email = "user@example.com";
            };
          };

          programs.fish = {
            enable = true;
            interactiveShellInit = ''
              set -g fish_greeting
              fastfetch
            '';
            shellAliases = {
              ls = "ls -alG";
              hms = "home-manager switch --flake ~/Projects/nixos#mac";
            };
          };

          programs.starship = {
            enable = true;
            enableFishIntegration = true;
          };

          programs.kitty = {
            enable = true;
            settings.shell = "${pkgs.fish}/bin/fish";
            extraConfig = ''
              include ${configDir}/dotfiles/kitty/kitty.conf
            '';
          };

          xdg.configFile."starship.toml".source =
            config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/starship/starship.toml";

          xdg.configFile."fastfetch".source =
            config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/fastfetch";
        }
      )
    ];
  };
}
