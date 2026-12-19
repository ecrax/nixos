# nix develop dev#python -c zsh

{ inputs, ... }: {
  perSystem = { pkgs, system, ... }: {
    devShells = {
      python = pkgs.mkShell {
        packages = with pkgs; [
          python3
          uv
          ruff
        ];
      };

      java = pkgs.mkShell {
        packages = with pkgs; [
          jdk21
          maven
          gradle
        ];
      };

      bun = pkgs.mkShell {
        packages = with pkgs; [
          bun
        ];
        DO_NOT_TRACK = 1;
      };

      rust =
        let
          fenix = inputs.fenix.packages.${system};
        in
        pkgs.mkShell {
          packages = [
            (fenix.complete.withComponents [
              "cargo"
              "clippy"
              "rust-src"
              "rustc"
              "rustfmt"
            ])
            fenix.rust-analyzer-nightly
          ];
        };
    };
  };
}
