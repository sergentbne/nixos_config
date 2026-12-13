{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.waydroid = { config, pkgs, ... }: {
    virtualisation.waydroid.enable = true;
    virtualisation.waydroid.package = pkgs.waydroid-nftables;

  };
}
