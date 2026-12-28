{
  description = "Build the Nix flakes starter guide";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs, ... }:
    let
      forSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux" "aarch64-linux"
        "x86_64-darwin" "aarch64-darwin"
      ];
    in {
      packages = forSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          fs = pkgs.lib.fileset;
        in {
          default = pkgs.stdenvNoCC.mkDerivation {
            name = "nix-starters-guide";
            src = fs.toSource {
              root = ./.;
              fileset = fs.unions [
                ./flake.nix
                ./src/main
                ./examples/starter/flake.nix
                ./examples/c/flake.nix
                ./examples/c/main.c
                ./examples/spring/flake.nix
              ];
            };
            # tag::pdf-build[]
            nativeBuildInputs = [ pkgs.asciidoctor-with-extensions ];
            buildPhase = ''
              asciidoctor-pdf --failure-level ERROR \
                -a pdf-fontsdir="$PWD/src/main/fonts" \
                -a pdf-themesdir="$PWD/src/main/themes/pdf" \
                -o starters-guide.pdf src/main/asciidoc/starters-guide.adoc
            '';
            # end::pdf-build[]
            installPhase = ''
              install -Dm644 starters-guide.pdf "$out/share/doc/nix-starters-guide/starters-guide.pdf"
            '';
          };
        });
      checks = forSystems (system: {
        guide = self.packages.${system}.default;
      });
    };
}
