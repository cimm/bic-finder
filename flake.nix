{
  description = "BIC Finder Development Environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

      in with pkgs; {
        devShells.default = mkShell {
          buildInputs = [
            bundix
            bundler
            ruby_4_0
          ];
        };
      }
    );
}
