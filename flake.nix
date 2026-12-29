{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      perSystem = { pkgs, ... }: {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            qmk
            gnumake
            gcc-arm-embedded
            git
          ];

          env = {
            SKIP_GIT = "true";
          };
        };

        shellHook = ''
            qmk git-submodule
            qmk clean
        '';
        formatter = pkgs.nixfmt-rs;
      };
    };
}
