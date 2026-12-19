{ homeAspects, ... }: {
  flake.modules.homeManager = with homeAspects; {
    communication.imports = [
      discord
      thunderbird
    ];

    creative-2d.imports = [
      pkgs-2d
      # affinity
    ];

    creative-3d.imports = [
      pkgs-3d
      blender-launcher
    ];

    creative-audio.imports = [
      audio-pkgs
    ];

    creative-games.imports = [
      games-pkgs
    ];

    creative-video.imports = [
      ffmpeg
      obs
      video-pkgs
    ];

    dev-core.imports = [
      pkgs-dev
      direnv
      git
      helix
      lazyvim
      tmux
      yazi
      zsh
    ];

    dev-gui.imports = [
      alacritty
      foot
      hoppscotch
      vscode
      zed
    ];

    office.imports = [
      helium
      latex
      libreoffice
      librewolf
      typst
      zen
      zotero
    ];
  };
}
