{ inputs, ... }:
{
  flake.modules.homeManager.tidal = { pkgs, ... }: {
    home.packages = [
      pkgs.sone
    ];
  };
}
