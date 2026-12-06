{ ... }:
{
  # Kitty, Starship, Fastfetch, Fish, and Git for hosts that are not the NixOS desktop.
  flake.homeModules.terminal =
    {
      config,
      pkgs,
      configDir,
      ...
    }:
    {
      programs.home-manager.enable = true;

      nix.package = pkgs.nix;
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      home.packages = with pkgs; [
        fastfetch
        gh
        nerd-fonts.jetbrains-mono
      ];

      fonts.fontconfig.enable = pkgs.stdenv.hostPlatform.isLinux;

      # macOS apps do not see fonts that live only in the Nix store.
      home.file = pkgs.lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
        "Library/Fonts/JetBrainsMonoNerdFont".source =
          "${pkgs.nerd-fonts.jetbrains-mono}/share/fonts/truetype/NerdFonts/JetBrainsMono";
      };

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
        shellAliases.ls = if pkgs.stdenv.hostPlatform.isDarwin then "ls -alG" else "ls -al --color";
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
    };
}
