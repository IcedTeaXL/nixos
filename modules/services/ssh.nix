{ ... }:
let
  adminKeys = [
  ];
in
{
  flake.nixosModules.ssh-server =
    { lib, ... }:
    {
      services.openssh = {
        enable = true;
        settings = {
          PasswordAuthentication = lib.mkDefault false;
          KbdInteractiveAuthentication = lib.mkDefault false;
          PermitRootLogin = lib.mkDefault "no";
        };
      };

      users.users.icedtea.openssh.authorizedKeys.keys = adminKeys;
    };

  flake.nixosModules.ssh-client =
    {
      programs.ssh = {
        startAgent = true;
        extraConfig = ''
          AddKeysToAgent yes
        '';
      };
    };
}
