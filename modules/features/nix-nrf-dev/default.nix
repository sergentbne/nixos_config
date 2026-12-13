{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.nix-nrf-dev = { config, pkgs, ... }: {
    users.groups.plugdev = { };
    users.users.gamer.extraGroups = [ "plugdev" ];
    imports = [ inputs.nix-nrf-dev.nixosModules.udevRules ];
  };
}
