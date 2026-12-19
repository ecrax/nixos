{ inputs, ... }:
{
  flake.modules.homeManager.pkgs-3d =
    { pkgs, ... }:
    let
      pkgsColmap = import inputs.nixpkgs-colmap {
        inherit (pkgs.stdenv.hostPlatform) system;
        config.allowUnfree = true;
      };
    in
    {
      home.packages = [
        pkgs.f3d
        pkgsColmap.pkgsCuda.colmap
      ];
    };
}
