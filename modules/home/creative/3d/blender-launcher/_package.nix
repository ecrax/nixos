{ mkDerivation, fetchzip }:

mkDerivation (finalAttrs: {
  pname = "Blender-Launcher-V2";
  version = "2.8.3";

  src = fetchzip {
    url = "https://github.com/Victor-IX/Blender-Launcher-V2/releases/download/v${finalAttrs.version}/Blender_Launcher_v${finalAttrs.version}_Linux_x64.zip";
    sha256 = "sha256-h/D/GVGMA9U2P504j5Cc6CJSfjzo3gDU5rp/UJNe+uA=";
    stripRoot = false;
  };
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    install -m755 -D $src/dist/release/Blender\ Launcher $out/bin/blenderlauncher
    runHook postInstall
  '';

  postInstall = ''
    mkdir -p $out/share/applications
    install -Dm444 $src/extras/blenderlauncher.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/blenderlauncher.desktop \
      --replace-fail 'Exec=/usr/bin/blenderlauncher' 'Exec=blenderlauncher'
    mkdir -p $out/share/icons
    cp -r $src/source/resources/icons/bl/bl_128.png $out/share/icons/blenderlauncher.png
  '';
})
