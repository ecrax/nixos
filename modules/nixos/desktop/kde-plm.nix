{
  flake.modules.nixos.kde-plm = { pkgs, ... }: {
    services = {
      displayManager = {
        plasma-login-manager.enable = true;
        defaultSession = "plasma";
      };
    };

    environment.etc = {
      "plasmalogin.conf" = {
        text = ''
          [Greeter][Wallpaper][org.kde.image][General]
          Image=file://${../../../wallpapers/firewatch-1.jpg}
        '';
        mode = "0444"; # 0644 originally
      };
    };
  };
}
