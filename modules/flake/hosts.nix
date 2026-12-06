{ config, lib, ... }:
let
  hosts = config.hosts;
  privateHosts = import ../../lib/private.nix "hosts.nix";
in
{
  options.hosts = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = { };
  };

  # Real addresses live in private/hosts.nix, which is not published.
  # A pure evaluation cannot read that file, so rebuild this machine with --impure.
  config.hosts = if privateHosts == null then { } else import privateHosts;

  # Resolves host names into addresses; creates ip = [ name ] for each host
  config.flake.nixosModules.hosts =
    {
      networking.hosts = lib.mapAttrs' (name: address: lib.nameValuePair address [ name ]) hosts;
    };
}
