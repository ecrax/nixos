{
  flake.modules.homeManager.blender-launcher =
    { pkgs, ... }:
    let
      fetchzip = pkgs.fetchzip;
      mkDerivation = pkgs.stdenv.mkDerivation;
      blender-launcher = (import ./_package.nix) { inherit mkDerivation fetchzip; };
    in
    {
      home.packages = [
        blender-launcher
      ];
    };
}
