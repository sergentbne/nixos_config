{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.waydroid = { config, pkgs, ... }: {
    virtualisation.waydroid.enable = true;
    # virtualisation.waydroid.package =
    #   if config.networking.nftables.enable then pkgs.waydroid-nftables else pkgs.waydroid;

  };
}
