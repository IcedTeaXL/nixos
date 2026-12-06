{ ... }:
{
  flake.nixosModules.brightness =
    { pkgs, ... }:
    {
      users.users.icedtea.extraGroups = [ "video" ];
      services.udev.packages = [ pkgs.brightnessctl ];
    };

  flake.homeModules.brightness =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.brightnessctl ];
    };
}
