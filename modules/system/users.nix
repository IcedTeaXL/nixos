{ ... }:
{
  flake.nixosModules.users =
    { pkgs, ... }:
    {
      programs.fish.enable = true;

      users.users.icedtea = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        shell = pkgs.fish;
      };
    };
}
