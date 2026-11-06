{ ... }:
let
  adminKeys = [
    "ssh-ed25519 REDACTED x0lie@main"
    "ssh-ed25519 REDACTED x0lie@laptop"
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

      users.users.x0lie.openssh.authorizedKeys.keys = adminKeys;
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
