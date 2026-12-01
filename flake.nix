{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nix-core = {
      url = "github:chusovich/nix-core/v2026.12.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-core, ... }: {
    nixosConfigurations.mnemosyne = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        nix-core.nixosModules.ai
        nix-core.nixosModules.tailscale
        nix-core.nixosModules.prometheus-exporters
        nix-core.nixosModules.beszel-agent-native
        nix-core.nixosModules.common
        nix-core.nixosModules.docker
        ./configuration.nix
      ];
    };
  };
}
