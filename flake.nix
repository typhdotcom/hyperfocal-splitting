{
  description = "Splitting of the hyperfocal subgroup modulo its derived subgroup, in Lean 4";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      # elan reads the toolchain from lean-toolchain.
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.curl
          pkgs.elan
          pkgs.git
        ];
      };
    };
}
