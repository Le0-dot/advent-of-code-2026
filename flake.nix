{
  description = "Advent Of Code 2026 solutions in uiua";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs =
    { nixpkgs, flake-utils, ... }:
    let
      perSystem =
        { pkgs, lib, ... }:
        {
          packages =
            let
              files = builtins.attrNames (lib.filterAttrs (_: type: type == "regular") (builtins.readDir ./src));
              sources = builtins.listToAttrs (
                builtins.map (file: {
                  name = lib.removeSuffix ".ua" file;
                  value = ./src/${file};
                }) files
              );
              writeUiuaScriptBin =
                name: source:
                pkgs.writeShellScriptBin name ''
                  exec ${lib.getExe pkgs.uiua} run --no-format --stdin ${source} "$@"
                '';
            in
            builtins.mapAttrs writeUiuaScriptBin sources;
          devShells.default = pkgs.mkShell {
            packages = [
              pkgs.nil
              pkgs.uiua
            ];
          };
          formatter = pkgs.treefmt.withConfig {
            runtimeInputs = [
              pkgs.nixfmt
              pkgs.deadnix
            ];
            settings = {
              on-unmatched = "info";
              tree-root-file = "flake.nix";
              formatter = {
                nixfmt = {
                  command = "nixfmt";
                  includes = [ "*.nix" ];
                };
                deadnix = {
                  command = "deadnix";
                  options = [
                    "--edit"
                    "--no-lambda-arg"
                    "--no-lambda-pattern-names"
                  ];
                  includes = [ "*.nix" ];
                };
              };
            };
          };
        };
    in
    flake-utils.lib.eachDefaultSystem (
      system:
      perSystem {
        inherit system;
        pkgs = nixpkgs.legacyPackages.${system};
        lib = nixpkgs.lib;
      }
    );
}
