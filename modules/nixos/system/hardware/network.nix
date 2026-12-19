{inputs, ...}: {
  flake.modules.nixos.network =
    { pkgs, ... }:
    {
      imports = [
        inputs.anyconnect-webauth.nixosModules.default
      ];

      networking.networkmanager.enable = true;
      services.vnstat.enable = true;
      environment.systemPackages = with pkgs; [
        python313Packages.dbus-python
      ];

      # Firewall
      networking.firewall.enable = true;
      networking.nftables.enable = true;

      services.firewalld = {
        enable = true;
        # Optional for NetworkManager, block inbound connections for new/public/untrusted WiFi connections
        settings.DefaultZone = "drop";
      };

      networking.networkmanager.plugins = with pkgs; [
        # networkmanager-iodine
        # networkmanager-libreswan
        # networkmanager-l2tp
        networkmanager-openconnect
        networkmanager-openvpn
        # networkmanager-sstp
        # networkmanager-strongswan
      ];

      # DNS
      networking.nameservers = [
        "8.8.8.8"
        "8.8.4.4"
        "2001:4860:4860::8888"
        "2001:4860:4860::8844"
      ];
      ## ignore isp/dhcp provided dns servers
      networking.dhcpcd.extraConfig = "nohook resolv.conf";
      networking.networkmanager.dns = "none";
      networking.networkmanager.settings.connection = {
        "ipv4.ignore-auto-dns" = "true";
        "ipv6.ignore-auto-dns" = "true";
      };


      services.anyconnect-webauth = {
        enable = true;
        connections = {
          uni = {
            gateway = "vpn.th-koeln.de";
            # connectionName = "Work VPN"; # optional, defaults to the attribute name
          };
        };
      };
    };
}
