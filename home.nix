{ config, pkgs, configDir, ... }:

{
  home.username = "icedtea";
  home.homeDirectory = "/home/icedtea";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    adw-gtk3
    awscli2
    claude-code
    discord
    direnv
    dnsutils
    efibootmgr
    fastfetch
    fluxcd
    gh
    git
    go-task
    grimblast
    grok-build
    hyprpicker
    jellyfin-desktop
    jellyfin-mpv-shim
    jq
    mpv
    kitty
    kubecolor
    kubectl
    nemo
    nerd-fonts.jetbrains-mono
    nixd
    nixfmt
    openbao
    plezy
    plex-desktop
    plex-mpv-shim
    qtengine
    sops
    spotify
    talhelper
    talosctl
    tcpdump
    terraform
    tree
    vesktop
    vlc
    wget
    wireguard-tools
    wpsoffice
  ];

  programs.vscodium = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        arrterian.nix-env-selector
        editorconfig.editorconfig
        jnoortheen.nix-ide
        mkhl.direnv
      ];
      userSettings = {
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "nix.serverSettings" = {
          "nixd" = {
            "nixpkgs" = {
              "expr" = "import (builtins.getFlake \"${configDir}\").inputs.nixpkgs { }";
            };
            "options" = {
              "nixos" = {
                "expr" = "(builtins.getFlake \"${configDir}\").nixosConfigurations.main.options";
              };
              "home-manager" = {
                "expr" = "(builtins.getFlake \"${configDir}\").nixosConfigurations.main.options.home-manager.users.type.getSubOptions []";
              };
            };
          };
        };
      };
    };
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.catppuccin-cursors.latteDark;
    name = "catppuccin-latte-dark-cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true;
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting
      fastfetch
    '';
    functions.theme = {
      description = "Switch between the iced tea and Catppuccin Mocha themes";
      body = ''
        ~/Projects/nixos/dotfiles/themes/theme $argv
      '';
    };
    shellAliases = {
      ls = "ls -al --color";
      nrs = "sudo nixos-rebuild switch --impure --flake ~/Projects/nixos";
      d = "docker";
      k = "kubecolor";
      t = "talosctl";
      dcud = "docker compose up -d";
      dcd = "docker compose down";
      windows = "sudo efibootmgr -n 0000 && sudo reboot";
    };
  };

  programs.go.enable = true;

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.nix-index = {
    enable = true;
    enableFishIntegration = true;
  };
  programs.nix-index-database.comma.enable = true;

  home.file."Pictures/Wallpapers".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/wallpapers";

  home.file.".config/kitty".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/kitty";

  home.file.".config/fastfetch".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/fastfetch";

  home.file."Projects/.editorconfig".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/editorconfig";

  # The shims give mpv its own window, so the G61SH can take PQ.
  # jellyfin-desktop and plex-desktop embed playback in a Qt surface and stay SDR.
  # Playback has to be fullscreen before Hyprland switches the output.
  # plex-mpv-shim already sets fullscreen in conf.json.
  xdg.configFile."jellyfin-mpv-shim/mpv.conf".text = ''
    vo=gpu-next
    gpu-api=vulkan
    gpu-context=waylandvk
    hwdec=auto-safe
    target-colorspace-hint=yes
    target-colorspace-hint-mode=source
  '';

  # Shim reads this file, not ~/.config/mpv/mpv.conf.
  xdg.configFile."plex-mpv-shim/mpv.conf".text = ''
    vo=gpu-next
    gpu-api=vulkan
    gpu-context=waylandvk
    hwdec=auto-safe
    target-colorspace-hint=yes
    target-colorspace-hint-mode=source
  '';

  xdg.configFile."mpv/mpv.conf".text = ''
    vo=gpu-next
    gpu-api=vulkan
    gpu-context=waylandvk
    hwdec=auto-safe
    target-colorspace-hint=yes
    target-colorspace-hint-mode=source
  '';

  xdg.configFile."starship.toml".source =
    config.lib.file.mkOutOfStoreSymlink "${configDir}/dotfiles/starship/starship.toml";

  xdg.configFile."wireplumber/wireplumber.conf.d/51-prefer-minifuse-mic.conf".text = ''
    monitor.alsa.rules = [
      {
        matches = [
          { node.name = "~alsa_input.usb-ARTURIA_MiniFuse.*Mic.*" }
        ]
        actions = {
          update-props = {
            priority.session = 3000
          }
        }
      }
    ]
  '';
}
