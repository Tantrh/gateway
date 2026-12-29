{
  description = "Sharbh Gateway blind-streaming inference router";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    tantrh-packages.url = "github:Tantrh/packages";
  };
  outputs = { self, nixpkgs, tantrh-packages }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system: {
        srx-gateway = tantrh-packages.packages.${system}.srx-gateway;
        default = tantrh-packages.packages.${system}.srx-gateway;
      });
      devShells = forAllSystems (system:
        let pkgs = import nixpkgs { inherit system; };
        in {
          default = pkgs.mkShell {
            packages = [ pkgs.rustc pkgs.cargo pkgs.pkg-config ];
          };
        });
    };
}
