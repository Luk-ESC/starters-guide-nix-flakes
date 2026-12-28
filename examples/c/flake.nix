{
  description = "Minimal C development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.stdenv.cc pkgs.gnumake pkgs.gdb ];
        shellHook = ''
          echo "C compiler: $(cc --version | head -n 1)"
        '';
      };

      packages.${system}.default = pkgs.stdenv.mkDerivation {
        pname = "hello-nix-c";
        version = "1.0.0";
        src = pkgs.lib.fileset.toSource {
          root = ./.;
          fileset = pkgs.lib.fileset.unions [
            ./Makefile ./main.c
          ];
        };
        nativeBuildInputs = [ pkgs.gnumake ];
        installPhase = ''
          make install PREFIX="$out"
        '';
      };
    };
}
