{ ... }:
{
  flake.nixosModules.gaming = {
    programs.steam.enable = true;
    programs.gamemode = {
      enable = true;
      settings = {
        cpu = {
          pin_cores = "yes";
          park_cores = "yes";
        };
      };
    };
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };

  flake.homeModules.gaming =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        gamescope
        mangohud
        prismlauncher
        protonplus
        xrandr
        wowup-cf
        wineWow64Packages.staging
        winetricks
        lutris

      ];

      xdg.configFile."MangoHud/MangoHud.conf".text = ''
        gpu_stats
        cpu_stats
        fps
        frametime
        # frame_timing_detailed
        dynamic_frame_timing
        fps_metrics=avg,0.01,0.001
        toggle_logging=Shift_L+F2
        output_folder=/home/icedtea/mangologs
      '';
    };
}
