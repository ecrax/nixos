{ inputs, ... }:
{
  flake.modules.homeManager.spotifast = { pkgs, ... }: {
    home.packages = [
      inputs.spotifast.packages."${pkgs.stdenv.hostPlatform.system}".default
      pkgs.spotify
    ];
  };

  flake.modules.nixos.spotifast = {
      networking.firewall = {
        allowedTCPPorts = [ 57621 ]; # Spotify local sync
        allowedUDPPorts = [ 5353 ];  # mDNS, for Spotify Connect discovery
      };
    };
}
