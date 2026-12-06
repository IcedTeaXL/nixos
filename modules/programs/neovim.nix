{ ... }:
{
  flake.homeModules.neovim =
    { config, pkgs, configDir, ... }:
    {
      home.sessionVariables.EDITOR = "nvim";

      home.packages =
        with pkgs;
        [
          fd
          gcc
          gnumake
          gofumpt
          gopls
          gotools
          lazygit
          lua-language-server
          neovim
          prettier
          ripgrep
          stylua
          tree-sitter
        ]
        ++ pkgs.lib.optionals pkgs.stdenv.hostPlatform.isLinux [
          wl-clipboard
        ];

      home.file.".config/nvim".source =
        config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/neovim";
    };
}
