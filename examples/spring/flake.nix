{
  description = "Spring Boot on JDK 17 and 21";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          mkJavaShell = jdk: pkgs.mkShell {
            packages = [
              jdk
              (pkgs.maven.override { jdk_headless = jdk; })
            ];
            JAVA_HOME = "${jdk}";
          };
        in {
          default = mkJavaShell pkgs.jdk17_headless;
          java17 = mkJavaShell pkgs.jdk17_headless;
          java21 = mkJavaShell pkgs.jdk21_headless;
        });
    };
}
