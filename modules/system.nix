{ ... }: {
  flake.nixosModules.system = { pkgs, ... }: {
    imports = [ /etc/nixos/hardware-configuration.nix ];
  };
}
