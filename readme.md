# Nix Flakes: A Starter’s Guide

Lukas Eschbacher

This guide shows how to use Nix flakes to build a C program and test a Spring Boot application with Java 17 and 21. The [root flake](flake.nix) builds the guide itself as a PDF.

## Try the examples

Run each command from the directory in the first column with Nix and flakes enabled.

| Directory | Command |
| --- | --- |
| [examples/starter](examples/starter) | `nix develop -c jq -r .nodes.nixpkgs.locked.rev flake.lock` |
| [examples/c](examples/c) (x86_64-linux) | `nix develop -c make run` |
| [examples/c](examples/c) | `nix build && ./result/bin/hello-nix` |
| [examples/spring](examples/spring) | `nix develop .#java17 -c mvn clean test` |
| [examples/spring](examples/spring) | `nix develop .#java21 -c mvn clean test` |

The Spring service uses its own Maven project. Run `nix develop .#java17 -c mvn spring-boot:run` there and visit http://localhost:8080/.
