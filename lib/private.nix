name:
let
  path = /home/icedtea/Projects/nixos/private + "/${name}";
in
if builtins.pathExists path then path else null
