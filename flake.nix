{
  description = "SMART Healthcard Playground";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs = { self, ... }@inputs:
    (inputs.flake-utils.lib.eachDefaultSystem
      (system:
        let
          pkgs = import inputs.nixpkgs { inherit system; };
        in
        {
          devShells.default = pkgs.mkShell rec {
            name = "shc-playground";
            buildInputs = [
              pkgs.beamPackages.elixir
              pkgs.beamPackages.elixir-ls
            ];
          };
        }));
}
