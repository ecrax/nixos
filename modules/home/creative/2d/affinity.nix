{ inputs, ... }:
{
  flake.modules.nixos.affinity = {
    nixpkgs.overlays = [ inputs.affinity-nix.overlays.default ];
  };

  flake.modules.homeManager.affinity =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.affinity-v3 ];
    };
}
